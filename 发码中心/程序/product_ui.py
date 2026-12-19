"""One-page Tk view. Catalog handles selection; original Service owns authorization."""
import json
import os
from pathlib import Path
import queue
import threading
import tkinter as tk
from tkinter import ttk, messagebox, filedialog
from product_catalog import Catalog, SelectionState, describe, vehicle_check
import center_theme as theme
from center_events import Events
from settings import alias_required, set_alias_required


class ToolWindow:
    def __init__(self, window, service, catalog=None):
        self.window=window;self.service=service;self.catalog=catalog or Catalog(root=service.root if service else None)
        self.state=SelectionState();self.busy=False;self.closing=False;self.auth=None;self.results=[]
        self.events=queue.Queue();self.controls=[];self.boxes=[];self.builds={}
        self.destroyed=False;self.after_id=None;self.request_view=None;self.lookup_result=None
        self.authorization_cache=None;self.authorization_vin=''
        self.latest_authorization_file=None
        self.existing_authorization=None
        self.vehicle='';self.tiles={};self.last_vin='';self.resetting=False
        self.history_dialog=None
        self.activity=Events();self.operation='';self.request_id=''
        self.action_visibility=None
        self.required=tk.BooleanVar(value=alias_required())
        self.settings_snapshot=self.required.get()
        theme.install(window)
        window.title('发码中心   /   哪吒 L · S 猎装')
        width=min(1000,max(600,window.winfo_screenwidth()-80))
        height=min(790,max(420,window.winfo_screenheight()-100))
        window.geometry(f'{width}x{height}');window.minsize(580,380)
        # Reserve the action area first. Only the form/content above it scrolls.
        footer=ttk.Frame(window,padding=(10,4,10,5),style='Bar.TFrame');footer.pack(side='bottom',fill='x')
        self.summary=tk.StringVar()
        summary_label=ttk.Label(footer,textvariable=self.summary,style='Bar.TLabel',foreground=theme.CYAN)
        summary_label.pack(anchor='w',padx=4)
        actions=ttk.Frame(footer,style='Bar.TFrame');actions.pack(fill='x')
        self.footer_actions=actions
        self.delivery_button=self.button(actions,'取包预览（不发码）',self.preview_delivery,'Accent.TButton')
        self.open_button=self.button(actions,'打开软件目录',self.open_delivery)
        self.auth_button=self.button(actions,'授权预览 / 发码',self.preview_auth,'Accent.TButton')
        self.confirm_button=self.button(actions,'确认签发',self.execute,'Warm.TButton')
        self.copy_button=self.button(actions,'复制授权结果',self.copy_result)
        self.open_authorization_button=self.button(actions,'打开授权目录',self.open_authorization_directory)
        self.clear_footer_button=self.button(actions,'下一辆 · 清空',self.clear_form)
        self.action_buttons=[self.delivery_button,self.open_button,self.auth_button,self.confirm_button,self.copy_button,
                             self.open_authorization_button,self.clear_footer_button]
        self.action_columns=0
        actions.bind('<Configure>',self.layout_actions)
        self.status=tk.StringVar(value='就绪')
        status_label=ttk.Label(footer,textvariable=self.status,wraplength=800,style='Bar.TLabel')
        status_label.pack(anchor='w',fill='x',pady=(4,0))
        footer.bind('<Configure>',lambda event:[label.configure(wraplength=max(180,event.width-44)) for label in (summary_label,status_label)])
        self.progress=ttk.Progressbar(footer,mode='indeterminate')
        body=ttk.Frame(window);body.pack(fill='both',expand=True)
        self.page_canvas=tk.Canvas(body,highlightthickness=0,borderwidth=0,bg=theme.BASE)
        page_scroll=ttk.Scrollbar(body,orient='vertical',command=self.page_canvas.yview)
        page_scroll.pack(side='right',fill='y');self.page_canvas.pack(side='left',fill='both',expand=True)
        self.page_canvas.configure(yscrollcommand=page_scroll.set)
        page=ttk.Frame(self.page_canvas,style='Page.TFrame')
        self.page_item=self.page_canvas.create_window((0,0),window=page,anchor='nw')
        page.bind('<Configure>',lambda _:self.page_canvas.configure(scrollregion=self.page_canvas.bbox('all')))
        self.page_canvas.bind('<Configure>',lambda e:self.page_canvas.itemconfigure(self.page_item,width=e.width))
        window.bind('<MouseWheel>',self.scroll_page,add='+')
        top=theme.banner(page)
        tools=ttk.Frame(top,style='Bar.TFrame');tools.place(relx=1,x=-16,y=34,anchor='e')
        self.button(tools,'刷新制品',self.refresh,'Header.TButton').pack(side='left',padx=(0,8))
        frame=ttk.Frame(page,padding=(12,8,12,4),style='Page.TFrame');frame.pack(fill='x')
        select,heading=theme.panel(frame,'01','车型与软件')
        ttk.Label(heading,text='日常取包无需填写 VIN',style='Hint.TLabel').pack(side='right')
        self.tile_row=ttk.Frame(select);self.tile_row.pack(fill='x',pady=(0,3))
        self.create_tiles()
        self.software=tk.StringVar();self.version=tk.StringVar();self.product=tk.StringVar();self.build=tk.StringVar()
        choices=ttk.Frame(select);choices.pack(fill='x')
        choices.columnconfigure(0,weight=1,uniform='pair');choices.columnconfigure(1,weight=1,uniform='pair')
        self.software_box=self.combo(choices,'软件',self.software,self.select_software,0)
        self.version_box=self.combo(choices,'车机版本',self.version,self.select_version,1)
        self.product_box=self.combo(choices,'授权包型',self.product,self.select_product,2)
        self.build_box=self.combo(choices,'软件包',self.build,self.select_build,3)
        self.choice_columns=2
        choices.bind('<Configure>',self.layout_choices)
        identity,heading=theme.panel(frame,'02','授权资料',theme.AMBER)
        required=ttk.Checkbutton(heading,text='首次签发必填使用人',variable=self.required,command=self.toggle_required)
        required.pack(side='right');self.controls.append(required)
        fields=ttk.Frame(identity);fields.pack(fill='x')
        self.vin=tk.StringVar();self.alias=tk.StringVar();self.note=tk.StringVar()
        for column,(label,var) in enumerate((('车架号 VIN',self.vin),('使用人',self.alias),('备注（可选）',self.note))):
            cell=ttk.Frame(fields);cell.grid(row=0,column=column,sticky='ew',padx=(0,8 if column<2 else 0))
            fields.columnconfigure(column,weight=(5,3,4)[column],uniform='fields')
            ttk.Label(cell,text=label,style='Hint.TLabel').pack(anchor='w',pady=(0,3))
            entry=ttk.Entry(cell,textvariable=var,width=10,font=(theme.FONT,10));entry.pack(fill='x')
            if var is self.alias:self.alias_entry=entry
            self.controls.append(entry);var.trace_add('write',self.input_changed)
        lookup_row=ttk.Frame(identity);lookup_row.pack(fill='x',pady=(5,0))
        self.vin_lookup_button=self.button(lookup_row,'查询 VIN / 核验车型',self.lookup_vin,'Accent.TButton')
        self.correct_button=self.button(lookup_row,'清除错发包',lambda:self.open_history('vehicle'),'Warm.TButton')
        self.history_button=self.button(lookup_row,'补填 / 修改使用人',self.manage_alias)
        self.again_button=self.button(lookup_row,'同车另选包型',self.same_vehicle)
        self.lookup_actions=[self.vin_lookup_button,self.correct_button,self.history_button,self.again_button]
        self.all_lookup_actions=list(self.lookup_actions)
        self.lookup_row=lookup_row;self.lookup_layout=None
        lookup_row.bind('<Configure>',lambda event:self.layout_lookup())
        self.authorization_hint=tk.StringVar()
        authorization_label=ttk.Label(identity,textvariable=self.authorization_hint,wraplength=800,foreground=theme.AMBER)
        authorization_label.pack(anchor='w',pady=(4,0))
        identity.bind('<Configure>',lambda e:authorization_label.configure(wraplength=max(180,e.width-24)))
        detail_panel,detail_title=theme.panel(frame,'03','核对与结果')
        self.technical=tk.BooleanVar(value=False)
        ttk.Checkbutton(detail_title,text='显示技术详情',variable=self.technical,command=self.render).pack(side='right')
        self.expand_button=self.button(detail_title,'查看全文',self.full_result)
        self.expand_button.pack(side='right',padx=12)
        detail=ttk.Frame(detail_panel);detail.pack(fill='x')
        self.output=tk.Text(detail,wrap='char',height=7,width=1,font=(theme.FONT,10),padx=10,pady=6,spacing3=2,
                            bg=theme.FIELD,fg='#c7dbea',relief='flat',highlightthickness=0,selectbackground=theme.ACTIVE)
        self.output.tag_configure('title',foreground=theme.CYAN,font=(theme.FONT,10,'bold'))
        self.output.pack(side='left',fill='both',expand=True)
        self.result_scroll=ttk.Scrollbar(detail,command=self.output.yview);self.result_scroll.pack(side='right',fill='y')
        self.output.configure(yscrollcommand=self.result_position)
        # Text consumes its own wheel; other page controls scroll the whole form.
        self.output.bind('<MouseWheel>',self.scroll_output)
        self.auxiliary=ttk.Frame(frame,padding=(10,5))
        self.auxiliary.pack(fill='x',pady=(0,5))
        utilities=ttk.Frame(self.auxiliary);utilities.pack(fill='x')
        self.button(utilities,'导出诊断',self.export_events).pack(side='right')
        self.links_button=self.button(utilities,'历史码关联',lambda:self.open_history('links'))
        self.links_button.pack(side='right',padx=7)
        self.show_auxiliary=tk.BooleanVar(value=False)
        self.controls.append(ttk.Checkbutton(utilities,text='展开历史软件包 / 组合查找',variable=self.show_auxiliary,command=self.toggle_auxiliary))
        self.controls[-1].pack(anchor='w')
        self.auxiliary_body=ttk.Frame(self.auxiliary)
        pending=ttk.Frame(self.auxiliary_body);pending.pack(fill='x',pady=(6,0))
        text=service.pending_text() if service else '验证窗口：未连接授权服务'
        self.pending_label=tk.StringVar(value=text)
        ttk.Label(pending,textvariable=self.pending_label,wraplength=760).pack(anchor='w')
        self.pending_frame=pending
        self.other=tk.BooleanVar(value=False)
        more=ttk.Checkbutton(self.auxiliary_body,text='查看历史、实验和有限接受包（状态各自保留）',variable=self.other,command=self.select_product)
        more.pack(anchor='w');self.controls.append(more);self.history_toggle=more
        ttk.Label(self.auxiliary_body,text='查找其他组合（只查已有包；无匹配时复制需求）：').pack(anchor='w',pady=(8,0))
        self.feature_frame=ttk.Frame(self.auxiliary_body);self.feature_frame.pack(fill='x',pady=3)
        self.features={k:tk.BooleanVar(value=k=='common') for k in self.catalog.data['features']}
        self.feature_controls=[]
        self.button(self.auxiliary_body,'查找组合 / 复制需求',self.request).pack(anchor='w',pady=3)
        self.feature_note=tk.StringVar(value='功能勾选用于查找，不会给现成软件包增删功能。公共采集尚未实现，后续新包才能加入。')
        note_label=ttk.Label(self.auxiliary_body,textvariable=self.feature_note,wraplength=800);note_label.pack(anchor='w',fill='x')
        self.auxiliary_body.bind('<Configure>',lambda e:note_label.configure(wraplength=max(180,e.width-24)))
        self.choose_vehicle('')
        window.protocol('WM_DELETE_WINDOW',self.close)
        window.bind('<Destroy>',self.on_destroy,add='+')
        self.after_id=window.after(40,self.poll)

    def toggle_auxiliary(self):
        if self.show_auxiliary.get():self.auxiliary_body.pack(fill='x',pady=(8,0))
        else:self.auxiliary_body.pack_forget()

    def create_tiles(self):
        for tile in self.tiles.values():tile.destroy()
        self.tiles={}
        for key,vehicle in self.catalog.data.get('vehicles',{}).items():
            versions=list(dict.fromkeys(system['version'] for software in self.catalog.selectable_software.values()
                if software.get('vehicle')==key for system in software['systems'] if system.get('target')))
            if not versions:continue
            tile=theme.VehicleTile(self.tile_row,vehicle,versions,lambda key=key:self.choose_vehicle(key))
            tile.pack(side='left',expand=True,fill='x',padx=3)
            self.tiles[key]=tile

    def choose_vehicle(self,key):
        if self.busy:return
        self.vehicle=key
        for name,tile in self.tiles.items():
            tile.selected=key==name;tile.paint()
        self.software.set('')
        options={name:software['label'] for name,software in self.catalog.selectable_software.items()
                 if software.get('vehicle','')==key}
        self.options(self.software_box,self.software,options,first=True)
        self.select_software()
        if not key and self.tiles:self.status.set('请选择本次办理的车型。')
        if key:self.activity.record('vehicle_check','selected')

    def clear_form(self,keep_vin=False):
        if self.busy:return
        self.resetting=True
        try:
            if not keep_vin:self.vin.set('')
            self.alias.set('');self.note.set('');self.other.set(False)
            self.last_vin=self.vin.get().strip().upper()
            self.authorization_vin='';self.authorization_cache=None;self.latest_authorization_file=None
            self.show_auxiliary.set(False);self.toggle_auxiliary()
            self.choose_vehicle('');self.page_canvas.yview_moveto(0)
            self.activity.record('form_reset','vin_changed' if keep_vin else 'cleared')
        finally:self.resetting=False

    def input_changed(self,*args):
        if self.resetting:return
        vin=self.vin.get().strip().upper()
        if self.last_vin and self.last_vin!=vin and (not vin or len(vin)>=17):
            self.clear_form(keep_vin=True);return
        if len(vin)==17:self.last_vin=vin
        self.invalidate();self.render()

    def same_vehicle(self):
        if self.busy:return
        self.note.set('');self.product.set('');self.product_box.set('请选择包型')
        self.select_product();self.page_canvas.yview_moveto(0);self.product_box.focus_set()

    def toggle_required(self):
        try:
            set_alias_required(self.required.get())
            self.settings_snapshot=self.required.get()
            self.invalidate();self.render()
            self.status.set('已保存使用人必填设置，请重新预览。')
            self.activity.record('alias_required','enabled' if self.required.get() else 'disabled')
        except Exception as error:
            self.required.set(self.settings_snapshot);self.fail(error)
            self.activity.record('alias_required','failed',error=error)

    def export_events(self):
        destination=filedialog.asksaveasfilename(parent=self.window,title='导出脱敏诊断',defaultextension='.log',
            filetypes=[('诊断日志','*.log')],initialfile='发码中心-操作诊断.log')
        if not destination:return
        try:
            self.activity.export(Path(destination));self.status.set('已导出脱敏操作诊断。')
        except FileExistsError:self.status.set('请使用新的文件名，以免覆盖已有文件。')
        except OSError as error:self.fail(error)

    def manage_alias(self):
        from alias_editor import AliasEditor
        if (not self.busy and self.service and self.authorization_cache and
                self.authorization_vin==self.vin.get().strip().upper() and self.authorization_cache.get('records')):
            AliasEditor(self)
        elif not self.busy:self.status.set('请先查询当前 VIN，并确认存在正式授权记录。')

    def open_history(self,mode):
        from history_dialog import HistoryDialog
        if self.busy or self.history_dialog or not self.service:return
        if mode=='vehicle' and (not self.vehicle or len(self.vin.get().strip())!=17):
            self.status.set('请先选择实际车型并填写完整 17 位 VIN。');return
        if mode=='vehicle' and (not self.authorization_cache or self.authorization_vin!=self.vin.get().strip().upper()):
            self.status.set('请先查询当前 VIN，再核对并处理车型记录。');return
        self.invalidate();self.authorization_cache=None;self.authorization_vin=''
        self.history_dialog=HistoryDialog(self,mode)
        self.history_dialog.load()

    def result_position(self,first,last):
        self.result_scroll.set(first,last)
        text='下方还有内容 · 查看全文' if float(last)<.999 else '查看全文'
        if self.expand_button.cget('text')!=text:self.expand_button.configure(text=text)

    def full_result(self):
        dialog=tk.Toplevel(self.window,bg=theme.BASE);dialog.title('核对与结果 · 全文')
        dialog.transient(self.window);dialog.grab_set();dialog.bind('<Escape>',lambda event:dialog.destroy())
        dialog.geometry(f'{min(880,dialog.winfo_screenwidth()-70)}x{min(570,dialog.winfo_screenheight()-100)}')
        ttk.Button(dialog,text='返回',command=dialog.destroy).pack(side='bottom',pady=10)
        text=tk.Text(dialog,wrap='char',font=(theme.FONT,11),padx=16,pady=14,spacing3=5,relief='flat',
                     background=theme.FIELD,foreground=theme.TEXT,selectbackground=theme.ACTIVE)
        scroll=ttk.Scrollbar(dialog,command=text.yview);scroll.pack(side='right',fill='y')
        text.pack(fill='both',expand=True);text.configure(yscrollcommand=scroll.set)
        text.insert('1.0',self.output.get('1.0','end-1c'));text.configure(state='disabled')

    def layout_lookup(self):
        width=self.lookup_row.winfo_width()
        visible=[button for button in self.lookup_actions if button.winfo_manager()=='grid']
        sizes=[button.winfo_reqwidth()+10 for button in visible]
        if not sizes:return
        layout=(width,tuple(sizes))
        if self.lookup_layout==layout:return
        self.lookup_layout=layout
        columns=len(sizes) if sum(sizes)<=width else max(1,min(3,width//max(sizes)))
        for index,button in enumerate(visible):
            button.grid(row=index//columns,column=index%columns,sticky='ew',padx=(0,7),pady=2)

    def layout_actions(self,event):
        visible=[button for button in self.action_buttons if button.winfo_manager()=='grid']
        if not visible:
            for column in range(8):event.widget.columnconfigure(column,weight=0,uniform='')
            return
        minimum=max(button.winfo_reqwidth() for button in visible)+8
        columns=min(4,max(1,event.width//minimum))
        if columns==self.action_columns:return
        self.action_columns=columns
        for column in range(8):event.widget.columnconfigure(column,weight=1 if column<columns else 0,uniform='buttons' if column<columns else '')
        for i,button in enumerate(visible):
            button.grid(row=i//columns,column=i%columns,sticky='ew',padx=3,pady=3)

    def layout_choices(self,event):
        columns=2 if event.width>=740 else 1
        if self.choice_columns==columns:return
        self.choice_columns=columns
        for index,box in enumerate(self.boxes):
            box.master.grid_configure(row=index//columns,column=index%columns,columnspan=2 if columns==1 else 1)

    def scroll_page(self,event):
        self.page_canvas.yview_scroll(-int(event.delta/120),'units');return 'break'

    def scroll_output(self,event):
        direction=-int(event.delta/120)
        first,last=self.output.yview()
        if (direction<0 and first<=0) or (direction>0 and last>=1):
            self.page_canvas.yview_scroll(direction,'units')
        else:self.output.yview_scroll(direction,'units')
        return 'break'

    def on_destroy(self,event):
        if event.widget is not self.window:return
        self.destroyed=True
        if self.after_id:
            self.window.after_cancel(self.after_id);self.after_id=None

    def rebuild_features(self):
        for control in self.feature_controls:
            self.controls.remove(control);control.destroy()
        self.feature_controls=[]
        relevant=set().union(*(set(p['features']) for p in self.catalog.products.values() if p['softwareId']==self.software.get()))
        for key in self.catalog.data['features']:
            if key not in self.features:self.features[key]=tk.BooleanVar(value=key=='common')
            if key!='common':self.features[key].set(False)
            if key=='common' or key not in relevant:continue
            check=ttk.Checkbutton(self.feature_frame,text=self.catalog.data['features'][key]['label'],variable=self.features[key],command=self.invalidate)
            check.pack(anchor='w');self.controls.append(check);self.feature_controls.append(check)

    def render(self):
        if self.lookup_result:
            from authorization_lookup import query_text
            software=self.catalog.software.get(self.software.get(),{}).get('label','')
            product=self.catalog.products.get(self.product.get(),{}).get('label','')
            selection=' / '.join(s for s in (software,'车机系统 '+self.version.get() if self.version.get() else '',product) if s)
            self.show(query_text(self.lookup_result,technical=self.technical.get(),selection=selection))
        elif self.request_view:
            self.show(self.request_view+(('\n\n—— 技术详情 ——\n'+json.dumps(self.request_data,ensure_ascii=False,indent=2)) if self.technical.get() else ''))
        elif self.auth:
            from app import preview_text
            self.show(preview_text(self.auth,technical=self.technical.get()))
        elif self.existing_authorization:
            r=self.existing_authorization
            self.show(r['label']+'\n'+r['ledgerStatus']+'\n原码文件标注版本：'+(r['fileVersion'] or '未标注')+
                '\n签名及稳定身份核验通过；不代表当前软件包已实车通过。\n文件：'+r['file']+'\n激活码：\n'+r['code'])
        elif self.results:
            return
        else:
            item=self.state.preview or self.builds.get(self.build.get())
            if item:
                text=describe(item,self.catalog,technical=self.technical.get())
                if self.state.preview:
                    text='取包预览已通过 · 仅核对软件包\n'+self.delivery_guidance(item)+'\n\n'+text
                self.show(text)
            else:self.show_selection_hint()

    def show_selection_hint(self):
        software=self.catalog.software.get(self.software.get(),{})
        system=next((choice for choice in software.get('systems',[]) if choice['version']==self.version.get()),{})
        if not self.software.get():text='请选择车型\n选择后只显示对应的软件和车机版本。'
        elif not self.version.get():text='请选择车机版本\n请按车辆实际版本取包，不同版本的软件包不可混用。'
        elif not self.product.get():text='请选择授权包型\n取包无需填写 VIN。查询已有授权可直接输入 VIN。'
        elif self.builds:text='请选择软件包\n请先核对所选构建的接收状态。'
        else:text=system.get('reason','没有匹配的已接收软件包。可查找组合或复制构建需求。')
        self.show(text);self.status.set(text.splitlines()[0])

    def button(self, parent, label, command, style='TButton'):
        button=ttk.Button(parent,text=label,command=command,style=style,width=0)
        self.controls.append(button);return button

    def combo(self,parent,label,var,callback,index):
        row=ttk.Frame(parent);row.grid(row=index//2,column=index%2,sticky='ew',padx=(3,8),pady=3)
        ttk.Label(row,text=label,width=8,style='Hint.TLabel').pack(side='left')
        box=ttk.Combobox(row,state='readonly',width=1,font=(theme.FONT,10));box.pack(side='left',fill='x',expand=True)
        box.prompt='请选择'+label
        def selected(_):
            if box.current()>=0:var.set(box.keys[box.current()]);callback()
        box.bind('<<ComboboxSelected>>',selected)
        box.bind('<MouseWheel>',self.scroll_page)
        self.controls.append(box);self.boxes.append(box);return box

    def options(self,box,var,options,first=False):
        box.keys=list(options);box.configure(values=list(options.values()))
        if var.get() not in options:
            unique=len(options)==1 and box is not self.build_box
            var.set(next(iter(options),'') if first or unique or not self.tiles else '')
        box.configure(state='readonly' if options else 'disabled')
        box.set(options.get(var.get(),box.prompt if options else '—'))

    def invalidate(self):
        self.state.invalidate();self.auth=None;self.results=[];self.request_view=None;self.lookup_result=None
        if self.existing_authorization:self.latest_authorization_file=None
        self.existing_authorization=None
        if self.vin.get().strip().upper()!=self.authorization_vin:
            self.authorization_cache=None;self.authorization_vin=''
            self.latest_authorization_file=None
        self.show('')
        self.status.set('选择或输入已变化；旧预览失效，请重新预览。')
        self.sync_buttons()

    def select_software(self):
        self.state.choose('software',self.software.get());self.version.set('');self.product.set('');self.build.set('')
        self.rebuild_features()
        s=self.catalog.software.get(self.software.get())
        systems={v['version']:v['version']+('（'+v['reason']+'）' if not v.get('target') else '') for v in s['systems']} if s else {}
        self.options(self.version_box,self.version,systems);self.select_version()

    def select_version(self):
        self.state.choose('version',self.version.get());self.product.set('');self.build.set('')
        products={k:p['label'] for k,p in self.catalog.products.items() if p['softwareId']==self.software.get() and self.version.get()}
        self.options(self.product_box,self.product,products);self.select_product()

    def select_product(self):
        self.state.choose('product',self.product.get());self.build.set('');self.builds={}
        self.invalidate()
        try:
            if self.product.get() and self.version.get():
                rows=self.catalog.records(self.product.get(),self.version.get(),True)
                self.builds={r['buildId']:r for r in rows if self.other.get() or r['window']=='当前' or r['kind']=='experimental'}
            labels={k:(r['window']+' '+r['status']+' / '+k) for k,r in self.builds.items()}
            current=next((key for key,row in self.builds.items() if row['window']=='当前'),'')
            self.build.set(current)
            self.options(self.build_box,self.build,labels)
            self.select_build()
        except Exception as error: self.fail(error)

    def select_build(self):
        self.state.choose('build',self.build.get());self.invalidate()
        item=self.builds.get(self.build.get())
        if item:
            for key,var in self.features.items():var.set(key in item['features'])
            self.render()
            self.status.set('已选择软件包')
        else:self.show_selection_hint()
        self.sync_buttons()

    def selected_authorization(self):
        item=self.builds.get(self.build.get())
        if not item or not self.authorization_cache or self.vin.get().strip().upper()!=self.authorization_vin:
            return None
        from authorization_lookup import decision
        plan=decision(self.authorization_cache,item)
        if self.authorization_cache.get('recovering')==item.get('profile') and item.get('profile'):
            return dict(action='recover',reason='按原预览继续未完成事务。')
        matches=[r for r in self.authorization_cache['records'] if r['enhancementId']==item['enhancementId'] and r['author']==item.get('author')]
        check,reason=vehicle_check(self.catalog.data,self.vehicle,self.authorization_cache)
        if check=='blocked':return dict(action='blocked',reason=reason,vehicleConflict=True)
        plan['canRetrieve']=bool(len(matches)==1 and not matches[0].get('corrected') and matches[0]['state']!='conflict'
                                 and matches[0]['fileCount'] and item.get('activationMode')=='vin'
                                 and (plan['action']=='reuse' or matches[0]['state']=='directory-only'))
        if len(matches)==1 and not matches[0]['fileCount']:
            plan['retrievalReason']='已有授权登记，但本机缺少原码文件；请恢复原文件，不会补发。'
        return plan

    def vehicle_status(self):
        if not self.vehicle or not self.authorization_cache or self.authorization_vin!=self.vin.get().strip().upper():return '',''
        return vehicle_check(self.catalog.data,self.vehicle,self.authorization_cache)

    def delivery_guidance(self,item):
        if item.get('activationMode')=='none':return '当前软件包免激活。'
        conflict=self.vehicle_status()[0]=='blocked'
        if not item.get('signable'):
            reason=item.get('admissionReason','当前包尚未获得 VIN 签发准入，不能首次发码。')
            return ('车型冲突，请核对「清除错发包」。' if conflict else '')+reason
        if conflict:return '车型冲突。请核对车辆后，到「清除错发包」逐笔标记误选。'
        if not self.vin.get().strip():return '如需发码，请填写 VIN，再点「授权预览」。'
        plan=self.selected_authorization()
        if plan and plan['action']=='blocked':return plan['reason']
        if plan and plan.get('canRetrieve'):return '已有授权，请点「原授权 · 只读预览」。'
        if plan and plan['action']=='reuse':return plan.get('retrievalReason','同一 VIN 和增强 ID 已有授权，沿用原码。')
        if plan and plan['action']=='new' and self.vehicle_status()[0]=='matched':return '车型一致，此增强 ID 尚未发码。请点「首次授权预览」。'
        return '如需发码，请点「授权预览」，核对后确认签发。'

    def sync_buttons(self):
        if not hasattr(self,'confirm_button'): return
        item=self.builds.get(self.build.get(),{})
        model=self.catalog.data.get('vehicles',{}).get(self.vehicle,{})
        summary=[model.get('label','尚未选择车型'),self.version.get(),self.catalog.products.get(self.product.get(),{}).get('label','')]
        if self.vin.get().strip():summary.extend(['VIN 尾号 '+self.vin.get().strip()[-6:],self.alias.get().strip()[:14] or '未填使用人'])
        self.summary.set('    /    '.join(part for part in summary if part))
        vin=self.vin.get().strip()
        full_vin=len(vin)==17
        current_query=bool(self.service and self.authorization_cache and self.authorization_vin==vin.upper())
        records=(self.authorization_cache or {}).get('records',[])
        check,reason=self.vehicle_status()
        other_vehicle_record=any(row.get('corrected') or
            not row.get('corrected') and row.get('vehicle')!=self.vehicle for row in records)
        show_clear=bool(current_query and self.vehicle and other_vehicle_record)
        show_alias=bool(current_query and records)
        show_same=bool(self.product.get() and full_vin)
        show_lookup=bool(self.service and full_vin)
        lookup_actions=[self.vin_lookup_button] if show_lookup else []
        if show_clear:lookup_actions.append(self.correct_button)
        if show_alias:lookup_actions.append(self.history_button)
        if show_same:lookup_actions.append(self.again_button)
        for button in self.all_lookup_actions:
            if button in lookup_actions:
                if button.winfo_manager()!='grid':button.grid(row=0,column=0,sticky='ew',padx=(0,7),pady=2)
            else:button.grid_remove()
        self.lookup_actions=lookup_actions
        self.vin_lookup_button.configure(state='normal' if show_lookup and not self.busy else 'disabled')
        self.correct_button.configure(state='normal' if show_clear and not self.busy else 'disabled')
        self.history_button.configure(state='normal' if show_alias and not self.busy else 'disabled')
        self.again_button.configure(state='normal' if show_same and not self.busy else 'disabled')
        self.layout_lookup()
        self.links_button.configure(state='normal' if self.service and not self.busy else 'disabled')
        show_delivery=bool(item.get('available'))
        show_open=bool(self.state.preview and not self.auth and not self.existing_authorization)
        show_auth=bool(current_query and item.get('activationMode')=='vin' and full_vin and not (check=='blocked' and show_clear))
        show_confirm=bool(self.auth and self.state.preview and not self.existing_authorization)
        show_copy=bool(self.results or self.existing_authorization)
        show_authorization_directory=bool(self.latest_authorization_file or self.existing_authorization)
        has_input=bool(self.vehicle or self.software.get() or self.version.get() or self.product.get() or self.build.get() or vin or self.alias.get() or self.note.get() or show_copy or show_authorization_directory)
        visible_actions=[]
        for button,visible in ((self.delivery_button,show_delivery),(self.open_button,show_open),(self.auth_button,show_auth),
            (self.confirm_button,show_confirm),(self.copy_button,show_copy),(self.open_authorization_button,show_authorization_directory),
            (self.clear_footer_button,has_input)):
            if visible:
                if button.winfo_manager()!='grid':button.grid(row=0,column=0,sticky='ew',padx=3,pady=3)
                visible_actions.append(button)
            else:button.grid_remove()
        self.action_buttons=visible_actions
        self.action_columns=0
        self.layout_actions(type('Event',(),{'width':self.footer_actions.winfo_width(),'widget':self.footer_actions})())
        visibility=(tuple(button.cget('text') for button in lookup_actions),
            tuple(button.cget('text') for button in visible_actions),
            'lookup_ready' if show_lookup and current_query else 'lookup_required' if show_lookup else 'lookup_hidden',
            'vehicle_clear' if show_clear else 'vehicle_clear_hidden',
            'alias_maintenance' if show_alias else 'alias_maintenance_hidden')
        if visibility!=self.action_visibility:
            self.action_visibility=visibility
            if current_query or self.state.preview or self.auth or self.results:
                self.activity.record('button_visibility','|'.join(visibility[0]+visibility[1]+visibility[2:]),
                    self.request_id if current_query else '',package=self.builds.get(self.build.get()))
        self.delivery_button.configure(state='normal' if show_delivery and not self.busy else 'disabled')
        self.open_button.configure(state='normal' if show_open and not self.busy else 'disabled')
        plan=self.selected_authorization()
        action=plan['action'] if plan else None
        retrieve=bool(plan and plan.get('canRetrieve') and action!='blocked')
        auth_text='原授权 · 只读预览' if retrieve else (
            '测试签发预览' if action=='new' and item.get('testOnly') else
            {'reuse':'原码文件缺失','new':'首次授权预览','blocked':'先处理授权关联','recover':'恢复原事务'}.get(action,
                '授权预览' if vin else '先填写VIN'))
        auth_enabled=bool(show_auth and self.service and (retrieve or (item.get('signable') and action not in ('blocked','reuse'))))
        self.auth_button.configure(text=auth_text,state='normal' if not self.busy and auth_enabled else 'disabled')
        hint={'reuse':'已授权，沿用原码','new':'此增强 ID 未登记，需首次授权','blocked':plan.get('reason','') if plan else ''}.get(action,'')
        if retrieve:hint='已授权，可只读取回原码，不新签、不改台账'
        elif plan and plan.get('retrievalReason'):hint=plan['retrievalReason']
        if check=='matched' and action=='new':hint='同车型的其他包可保留。此增强 ID 未登记，可单独签发。'
        if item.get('testOnly') and item.get('signable'):
            hint='测试包允许签发VIN激活码，但该构建仍未正式验收'+(('；'+hint) if hint else '')
        if check=='blocked':
            hint=reason;self.auth_button.configure(text='处理车型冲突',state='disabled' if self.busy else 'normal')
        else:
            if check and not hint:hint=reason
        if item.get('activationMode')=='none':hint='当前包免激活，无需发码。'
        elif item and not item.get('signable'):
            hint=(reason+'\n' if check=='blocked' else '')+item.get('admissionReason','此包未获 VIN 签发准入，不能首次发码。')+(' 可只读取回已有原码。' if retrieve else '')
            if not retrieve and check!='blocked':self.auth_button.configure(text='未获签发准入')
        prefix=('车机 '+self.version.get()+' / '+item['label']+'  ·  ') if item else ''
        self.authorization_hint.set(prefix+hint if hint else '')
        plans=self.auth.get('authorization',{}) if self.auth else {}
        blocked=any(p['action']=='blocked' for p in plans.values())
        reuse=bool(plans) and all(p['action']=='reuse' for p in plans.values())
        confirm_text=('先处理授权关联' if blocked else ('确认复用原授权' if reuse else '确认首次签发')) if self.auth else {
            'reuse':'等待原授权预览','new':'等待首次授权预览','blocked':'先处理授权关联'}.get(action,'请先查询并预览授权')
        if self.auth and not reuse and any(i.get('testOnly') for i in self.auth.get('items',[])):
            confirm_text='确认测试签发'
        if self.existing_authorization:confirm_text='原码已取回'
        missing=bool(self.auth and self.auth.get('needsAlias') and not self.alias.get().strip())
        if missing:confirm_text='请补填使用人'
        if not self.auth and not self.existing_authorization:confirm_text='等待预览'
        readonly=reuse and not self.auth.get('recovering')
        if readonly:confirm_text='请只读取回'
        if self.auth and self.auth.get('recovering'):confirm_text='恢复原事务'
        self.confirm_button.configure(text=confirm_text,
            state='normal' if not self.busy and show_confirm and not blocked and not missing and not readonly else 'disabled')
        self.copy_button.configure(state='normal' if not self.busy and show_copy else 'disabled')
        self.open_authorization_button.configure(state='normal' if not self.busy and show_authorization_directory and self.latest_authorization_file else 'disabled')
        self.clear_footer_button.configure(state='disabled' if self.busy or not has_input else 'normal')

    def set_busy(self,busy):
        self.busy=busy
        for control in self.controls:
            box=control in self.boxes
            control.configure(state='disabled' if busy or (box and not control.keys) else ('readonly' if box else 'normal'))
        if busy:self.progress.pack(fill='x',pady=(3,0));self.progress.start(12)
        else:self.progress.stop();self.progress.pack_forget()
        self.sync_buttons()

    def show(self,text):
        self.output.configure(state='normal');self.output.delete('1.0','end');self.output.insert('1.0',text)
        self.output.yview_moveto(0)
        self.output.tag_add('title','1.0','1.end');self.output.configure(state='disabled')

    def start(self,kind,work):
        if self.busy: return
        generation=self.state.generation
        self.operation=kind;self.request_id=self.activity.record(kind,'started',package=self.builds.get(self.build.get()))
        self.state.preview=None;self.results=[];self.lookup_result=None;self.request_view=None;self.set_busy(True)
        self.existing_authorization=None;self.latest_authorization_file=None
        self.status.set({'execute':'正在处理原授权事务…','lookup':'正在按完整 17 位 VIN 查询授权记录…','pending':'正在核对历史资料与台账的对应关系…'}.get(kind,'正在核对制品…'))
        def worker():
            if self.service: self.service.progress=lambda message:self.events.put((generation,'phase',message))
            try: self.events.put((generation,kind,work()))
            except Exception as error: self.events.put((generation,'error',error))
            finally:
                if self.service: self.service.progress=None
        try: threading.Thread(target=worker,name='product-operation',daemon=False).start()
        except Exception as error: self.fail(error);self.set_busy(False)

    def preview_delivery(self):
        product,version,build=self.product.get(),self.version.get(),self.build.get()
        self.auth=None
        self.start('delivery',lambda:Catalog(self.catalog.config,self.catalog.root).delivery_preview(product,version,build))

    def lookup_vin(self):
        if not self.service:return
        self.invalidate();vin=self.vin.get()
        if len(vin.strip())!=17:
            self.status.set('请输入完整 17 位 VIN 后查询。');return
        self.authorization_cache=None;self.authorization_vin=''
        self.start('lookup',lambda:self.service.lookup_vin(vin))

    def read_existing(self):
        plan=self.selected_authorization()
        if not plan or not plan.get('canRetrieve'):return
        vin,product,version=self.vin.get(),self.product.get(),self.version.get()
        self.auth=None
        self.start('existing',lambda:self.service.existing_authorization(vin,product,version))

    def preview_auth(self):
        if not self.service: return
        if len(self.vin.get().strip())!=17:
            self.status.set('请输入完整 17 位 VIN 后再预览授权。');return
        if not self.vehicle:
            self.status.set('请先选择 VIN 所属的实际车型。');return
        if not self.authorization_cache or self.authorization_vin!=self.vin.get().strip().upper():
            self.status.set('请先查询当前 VIN 并核对车型，再预览授权。');return
        item=self.builds.get(self.build.get())
        if not item or item.get('activationMode')!='vin':
            self.status.set('当前软件包不需要 VIN 授权。');return
        if self.vehicle_status()[0]=='blocked':
            self.open_history('vehicle');return
        plan=self.selected_authorization()
        if plan and plan.get('canRetrieve'):
            self.read_existing()
            return
        if plan and plan['action']=='reuse':
            self.status.set(plan.get('retrievalReason','请先恢复并核对原授权文件；本操作不会补发。'));return
        if plan and plan['action']=='blocked':
            self.status.set(plan['reason']);return
        product,version,build=self.product.get(),self.version.get(),self.build.get()
        vin,alias,note=self.vin.get(),self.alias.get(),self.note.get()
        self.auth=None
        vehicle=self.vehicle
        self.start('auth',lambda:self.service.preview(vin,[product],alias,note,version,{product:build},vehicle=vehicle))

    def execute(self):
        if self.busy or not self.auth or not self.state.preview: return
        if any(p['action']=='blocked' for p in self.auth.get('authorization',{}).values()):return
        if not self.auth.get('recovering') and any(plan['action']=='reuse' for plan in self.auth['authorization'].values()):return
        from app import preview_text
        test_only=any(i.get('testOnly') for i in self.auth.get('items',[])) and not all(
            p.get('action')=='reuse' for p in self.auth.get('authorization',{}).values())
        title='确认测试签发' if test_only else '确认首次授权 / 明确恢复'
        if self.auth.get('needsAlias') and not self.alias.get().strip():return
        if not messagebox.askyesno(title,preview_text(self.auth)+'\n\n已对照车辆资料核对车型和车机版本，确认继续？',default='no',parent=self.window):
            self.activity.record('execute','cancelled',self.request_id);return
        snapshot=self.auth
        self.start('execute',lambda:self.service.execute(snapshot,vehicle_confirmed=True))

    def open_delivery(self):
        if self.busy or not self.state.preview or self.auth: return
        snapshot=self.state.preview
        self.start('open',lambda:Catalog(self.catalog.config,self.catalog.root).validate_preview(snapshot))

    def copy_result(self):
        if self.busy:return
        if self.existing_authorization:
            snapshot=self.existing_authorization
            self.start('copy-existing',lambda:self.service.validate_existing_authorization(snapshot))
            return
        if self.results:
            self.window.clipboard_clear();self.window.clipboard_append('\n\n'.join(r['label']+'\n'+r['code'] for r in self.results))

    def open_authorization_directory(self):
        if self.busy:return
        if self.existing_authorization:
            snapshot=self.existing_authorization
            self.start('open-existing',lambda:self.service.validate_existing_authorization(snapshot))
            return
        if self.busy or not self.latest_authorization_file:return
        path=Path(self.latest_authorization_file)
        if not path.is_file():
            self.status.set('最近一次授权文件已移动或不存在，请重新预览并复用原授权以确认位置。')
            return
        try:
            os.startfile(str(path.parent))
            self.status.set('已打开最近一次签发 / 复用的授权文件所在目录。')
        except OSError:
            self.status.set('无法打开授权文件目录，请按结果中的文件路径手动打开。')

    def request(self):
        try:
            self.invalidate()
            selected=[k for k,var in self.features.items() if var.get()]
            request=self.catalog.build_request(self.software.get(),self.version.get(),selected)
            matches=request['matchingProducts']
            software=self.catalog.software[self.software.get()]['label']
            names='、'.join(self.catalog.data['features'][key]['label'] for key in selected if key!='common') or '未选择业务功能'
            text=f'查找结果\n\n软件：{software}\n车机系统：{self.version.get()}\n期望功能：{names}\n\n'
            if matches:
                text+='已有组合：'+('、'.join(self.catalog.products[k]['label'] for k in matches))
                text+='\n可在上方“功能组合”选择，再检查软件包状态并预览取包。'
            else:
                text+='目前没有匹配的软件包。\n需交原构建流程评估制作；这里不会自动打包。'
            text+='\n\n勾选功能只用于查找，不能改动已有包内的功能。公共采集仍是后续新包计划。'
            self.request_view=text;self.request_data=request;self.render()
            self.window.clipboard_clear();self.window.clipboard_append(text)
            self.status.set('需求已复制；未启动构建，也未进入授权。')
        except Exception as error: self.fail(error)

    def refresh(self):
        if self.busy: return
        try:
            self.catalog=Catalog(self.catalog.config,self.catalog.root)
            self.authorization_cache=None;self.authorization_vin=''
            self.create_tiles();self.choose_vehicle(self.vehicle if self.vehicle in self.tiles else '')
        except Exception as error: self.fail(error)

    def fail(self,error):
        from app import safe_error
        self.auth=None;self.state.preview=None
        self.results=[];self.existing_authorization=None;self.latest_authorization_file=None
        self.status.set(safe_error(error)+' 输入保留；如有原事务，请保留恢复资料。')
        self.sync_buttons()

    def poll(self):
        self.after_id=None
        if self.destroyed:return
        try:
            while True:
                generation,kind,value=self.events.get_nowait()
                if kind=='phase':
                    if generation==self.state.generation: self.status.set(value)
                    continue
                if generation!=self.state.generation:
                    self.activity.record(self.operation,'expired',self.request_id)
                    self.set_busy(False);continue
                if self.history_dialog:self.history_dialog.finish(kind,value)
                if kind=='error':
                    self.fail(value);self.activity.record(self.operation,'failed',self.request_id,error=value)
                elif kind in ('lookup','vehicle_history','exclude','restore','vehicle_resume'):
                    from authorization_lookup import query_summary
                    self.lookup_result=value;self.auth=None;self.state.preview=None
                    self.authorization_cache=value;self.authorization_vin=self.vin.get().strip().upper()
                    self.render();self.update_pending(value['pending'])
                    check,reason=self.vehicle_status()
                    outcome,summary=query_summary(value)
                    self.status.set(summary+'。'+(reason or '请选择实际车型。'))
                    self.activity.record('vin_lookup',outcome,self.request_id)
                    self.activity.record('vehicle_check',check or 'no_selection',self.request_id)
                elif kind in ('links','link'):
                    self.update_pending(value['summary'])
                    self.render()
                    self.status.set('已核对历史码关联。原台账和码文件保持不变。')
                elif kind=='auth':
                    from app import preview_text
                    self.authorization_cache=value['vinLookup'];self.authorization_vin=self.vin.get().strip().upper()
                    if value.get('recovering'):self.authorization_cache['recovering']=self.product.get()
                    self.auth=value;self.state.accept(generation,value);self.render();self.update_pending(value['vinLookup']['pending']);self.status.set('预览完成，请核对授权处理方式。')
                    self.activity.record('vehicle_check',value.get('vehicleStatus','unknown'),self.request_id)
                    if value.get('needsAlias') and not value['alias']:
                        self.alias_entry.focus_set();self.status.set('首次签发请填写使用人，再重新预览。')
                        self.activity.record('alias_required','missing',self.request_id)
                elif kind in ('existing','copy-existing','open-existing'):
                    self.auth=None;self.state.preview=None;self.existing_authorization=value
                    self.results=[value];self.latest_authorization_file=value['file'];self.render()
                    self.status.set('原码文件签名及身份核验通过，可复制或打开目录；未发码、未改台账。')
                    if kind=='copy-existing':
                        self.window.clipboard_clear();self.window.clipboard_append(value['label']+'\n'+value['code'])
                        self.status.set('已复制核验后的原码；未签发、未改台账。')
                    elif kind=='open-existing':
                        try:os.startfile(str(Path(value['file']).parent))
                        except OSError as error:self.fail(error)
                elif kind=='execute':
                    self.authorization_cache=None;self.authorization_vin=''
                    self.auth=None;self.results=value
                    if value:self.latest_authorization_file=value[-1]['file']
                    self.show('\n\n'.join(r['label']+'\n'+r['ledgerStatus']+'\n文件：'+r['file']+'\n激活码：\n'+r['code'] for r in value))
                    self.status.set('原授权事务完成；车端激活状态仍待确认。')
                else:
                    self.auth=None;self.request_view=None;self.state.accept(generation,value);self.render()
                    self.status.set(self.delivery_guidance(value))
                    if kind=='open':
                        try: os.startfile(str(Path(value['aep']).parent))
                        except OSError as error: self.fail(error)
                self.set_busy(False)
                if kind in ('lookup','vehicle_history','exclude','restore','vehicle_resume','auth','delivery','existing'):
                    item=self.builds.get(self.build.get())
                    if item:
                        plan=self.selected_authorization()
                        self.activity.record('vin_admission','allowed' if item.get('signable') else 'blocked',self.request_id,package=item)
                        if plan:self.activity.record('authorization',plan['action'],self.request_id,package=item)
                if kind!='error':self.activity.record(kind,'displayed',self.request_id)
                if self.closing: self.window.destroy();return
        except queue.Empty: pass
        if not self.destroyed:self.after_id=self.window.after(40,self.poll)

    def update_pending(self,summary):
        self.pending_label.set('历史资料（所有车辆）：'+str(summary['unresolved'])+'项待关联，'+str(summary['matched'])+'项已对应台账。')

    def close(self):
        if not self.busy: self.window.destroy();return
        if messagebox.askyesno('正在处理','等待本次完成或报错后关闭？请保留在途事务。',parent=self.window):
            self.closing=True;self.status.set('等待本次完成或报错后关闭。')


def gui(service, smoke=False):
    window=tk.Tk()
    ToolWindow(window,service)
    if smoke: window.after(300,window.destroy)
    window.mainloop()
