"""One-page Tk view. Catalog handles selection; original Service owns authorization."""
import json
import os
from pathlib import Path
import queue
import threading
import tkinter as tk
from tkinter import ttk, messagebox
from product_catalog import Catalog, SelectionState, describe


class ToolWindow:
    def __init__(self, window, service, catalog=None):
        self.window=window;self.service=service;self.catalog=catalog or Catalog(root=service.root if service else None)
        self.state=SelectionState();self.busy=False;self.closing=False;self.auth=None;self.results=[]
        self.events=queue.Queue();self.controls=[];self.boxes=[];self.builds={}
        self.destroyed=False;self.after_id=None;self.request_view=None;self.lookup_result=None
        self.authorization_cache=None;self.authorization_vin=''
        self.latest_authorization_file=None
        self.existing_authorization=None
        window.title('发码中心 · 选包与首次授权')
        width=min(960,max(600,window.winfo_screenwidth()-80))
        height=min(820,max(420,window.winfo_screenheight()-100))
        window.geometry(f'{width}x{height}');window.minsize(580,380)
        # Reserve the action area first. Only the form/content above it scrolls.
        footer=ttk.Frame(window,padding=(12,6,12,8));footer.pack(side='bottom',fill='x')
        actions=ttk.Frame(footer);actions.pack(fill='x')
        self.delivery_button=self.button(actions,'预览已有包',self.preview_delivery)
        self.open_button=self.button(actions,'打开包所在目录',self.open_delivery)
        self.auth_button=self.button(actions,'首次授权 / 恢复预览',self.preview_auth)
        self.confirm_button=self.button(actions,'确认签发 / 复用',self.execute)
        self.copy_button=self.button(actions,'复制授权结果',self.copy_result)
        self.open_authorization_button=self.button(actions,'打开授权文件所在目录',self.open_authorization_directory)
        self.action_buttons=[self.delivery_button,self.open_button,self.auth_button,self.confirm_button,self.copy_button,self.open_authorization_button]
        self.action_columns=0
        actions.bind('<Configure>',self.layout_actions)
        self.status=tk.StringVar(value='就绪')
        status_label=ttk.Label(footer,textvariable=self.status,wraplength=800)
        status_label.pack(anchor='w',fill='x',pady=(4,0))
        footer.bind('<Configure>',lambda e:status_label.configure(wraplength=max(180,e.width-24)))
        self.progress=ttk.Progressbar(footer,mode='indeterminate');self.progress.pack(fill='x',pady=(3,0))
        body=ttk.Frame(window);body.pack(fill='both',expand=True)
        self.page_canvas=tk.Canvas(body,highlightthickness=0,borderwidth=0)
        page_scroll=ttk.Scrollbar(body,orient='vertical',command=self.page_canvas.yview)
        page_scroll.pack(side='right',fill='y');self.page_canvas.pack(side='left',fill='both',expand=True)
        self.page_canvas.configure(yscrollcommand=page_scroll.set)
        frame=ttk.Frame(self.page_canvas,padding=(12,8))
        self.page_item=self.page_canvas.create_window((0,0),window=frame,anchor='nw')
        frame.bind('<Configure>',lambda _:self.page_canvas.configure(scrollregion=self.page_canvas.bbox('all')))
        self.page_canvas.bind('<Configure>',lambda e:self.page_canvas.itemconfigure(self.page_item,width=e.width))
        window.bind('<MouseWheel>',self.scroll_page,add='+')
        top=ttk.Frame(frame);top.pack(fill='x')
        hint=ttk.Label(top,text='日常更新：选对应版本取包。新类型首次需要激活时，再进入授权。',wraplength=720)
        hint.pack(side='left',fill='x',expand=True)
        top.bind('<Configure>',lambda e:hint.configure(wraplength=max(180,e.width-130)))
        self.button(top,'刷新制品',self.refresh).pack(side='right',padx=(8,0))
        select=ttk.LabelFrame(frame,text='① 软件与车机版本',padding=8);select.pack(fill='x',pady=5)
        self.software=tk.StringVar();self.version=tk.StringVar();self.product=tk.StringVar();self.build=tk.StringVar()
        self.software_box=self.combo(select,'软件',self.software,self.select_software)
        self.version_box=self.combo(select,'车机系统版本',self.version,self.select_version)
        combos=ttk.LabelFrame(frame,text='② 已有组合与软件包',padding=8);combos.pack(fill='x',pady=5)
        self.product_box=self.combo(combos,'授权包型',self.product,self.select_product)
        self.build_box=self.combo(combos,'软件包',self.build,self.select_build)
        identity=ttk.LabelFrame(frame,text='③ VIN查询 / 首次授权资料（普通取包不用填）',padding=8);identity.pack(fill='x',pady=5)
        self.vin=tk.StringVar();self.alias=tk.StringVar();self.note=tk.StringVar()
        for column,(label,var) in enumerate((('VIN（首次授权必填）',self.vin),('使用人（可选）',self.alias),('备注（可选）',self.note))):
            cell=ttk.Frame(identity);cell.grid(row=0,column=column,sticky='ew',padx=3);identity.columnconfigure(column,weight=1)
            ttk.Label(cell,text=label).pack(anchor='w');entry=ttk.Entry(cell,textvariable=var,width=14);entry.pack(fill='x')
            self.controls.append(entry);var.trace_add('write',lambda *_:self.invalidate())
        lookup_row=ttk.Frame(identity);lookup_row.grid(row=1,column=0,columnspan=3,sticky='ew',pady=(6,0))
        self.vin_lookup_button=self.button(lookup_row,'查询此VIN已有包型',self.lookup_vin)
        self.vin_lookup_button.pack(side='left')
        if not service:self.vin_lookup_button.configure(state='disabled')
        ttk.Label(lookup_row,text='查询所有包型，不发码。',wraplength=300).pack(side='left',padx=8)
        self.authorization_hint=tk.StringVar()
        authorization_label=ttk.Label(identity,textvariable=self.authorization_hint,wraplength=800)
        authorization_label.grid(row=2,column=0,columnspan=3,sticky='ew',pady=(4,0))
        identity.bind('<Configure>',lambda e:authorization_label.configure(wraplength=max(180,e.width-24)))
        detail_title=ttk.Frame(frame);detail_title.pack(fill='x',pady=(8,3))
        ttk.Label(detail_title,text='④ 选择结果与操作说明').pack(side='left')
        self.technical=tk.BooleanVar(value=False)
        ttk.Checkbutton(detail_title,text='显示技术详情',variable=self.technical,command=self.render).pack(side='right')
        detail=ttk.Frame(frame);detail.pack(fill='x')
        self.output=tk.Text(detail,wrap='word',height=12,font='TkDefaultFont',padx=10,pady=8,spacing1=2,spacing3=3)
        self.output.pack(side='left',fill='both',expand=True)
        scroll=ttk.Scrollbar(detail,command=self.output.yview);scroll.pack(side='right',fill='y');self.output.configure(yscrollcommand=scroll.set)
        # Text consumes its own wheel; other page controls scroll the whole form.
        self.output.bind('<MouseWheel>',self.scroll_output)
        self.auxiliary=ttk.LabelFrame(frame,text='辅助查询（可选，与首次授权分开）',padding=8)
        self.auxiliary.pack(fill='x',pady=(12,5))
        self.show_auxiliary=tk.BooleanVar(value=False)
        self.controls.append(ttk.Checkbutton(self.auxiliary,text='展开历史软件包 / 组合查找',variable=self.show_auxiliary,command=self.toggle_auxiliary))
        self.controls[-1].pack(anchor='w')
        self.auxiliary_body=ttk.Frame(self.auxiliary)
        pending=ttk.Frame(self.auxiliary_body);pending.pack(fill='x',pady=(6,0))
        text=service.pending_text() if service else '验证窗口：未连接授权服务'
        self.pending_label=tk.StringVar(value=text)
        ttk.Label(pending,textvariable=self.pending_label,wraplength=760).pack(anchor='w')
        self.pending_frame=pending
        if service: self.button(pending,'打开待关联清单',lambda:os.startfile(str(service.store.records/'待关联.json'))).pack(anchor='w',pady=3)
        if service:self.button(pending,'同步已有台账关联（不补账、不发码）',self.sync_pending).pack(anchor='w',pady=3)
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
        self.options(self.software_box,self.software,{k:s['label'] for k,s in self.catalog.selectable_software.items()})
        self.select_software()
        window.protocol('WM_DELETE_WINDOW',self.close)
        window.bind('<Destroy>',self.on_destroy,add='+')
        self.after_id=window.after(40,self.poll)

    def toggle_auxiliary(self):
        if self.show_auxiliary.get():self.auxiliary_body.pack(fill='x',pady=(8,0))
        else:self.auxiliary_body.pack_forget()

    def layout_actions(self,event):
        columns=max(1,min(3,event.width//220))
        if columns==self.action_columns:return
        self.action_columns=columns
        for c in range(3):event.widget.columnconfigure(c,weight=1 if c<columns else 0)
        for i,button in enumerate(self.action_buttons):
            button.grid(row=i//columns,column=i%columns,sticky='ew',padx=3,pady=3)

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
            selection=' / '.join(s for s in (software,'车机系统 '+self.version.get(),product) if s)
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
            if item:self.show(describe(item,self.catalog,technical=self.technical.get()))

    def button(self, parent, label, command):
        b=ttk.Button(parent,text=label,command=command);self.controls.append(b);return b

    def combo(self,parent,label,var,callback):
        row=ttk.Frame(parent);row.pack(fill='x',pady=2)
        ttk.Label(row,text=label,width=15).pack(side='left')
        box=ttk.Combobox(row,state='readonly');box.pack(side='left',fill='x',expand=True)
        def selected(_):
            var.set(box.keys[box.current()]);callback()
        box.bind('<<ComboboxSelected>>',selected)
        box.bind('<MouseWheel>',self.scroll_page)
        self.controls.append(box);self.boxes.append(box);return box

    def options(self,box,var,options):
        box.keys=list(options);box.configure(values=list(options.values()))
        if var.get() not in options: var.set(next(iter(options),''))
        box.set(options.get(var.get(),''))

    def invalidate(self):
        self.state.invalidate();self.auth=None;self.results=[];self.request_view=None;self.lookup_result=None
        self.existing_authorization=None;self.latest_authorization_file=None
        if self.vin.get().strip().upper()!=self.authorization_vin:
            self.authorization_cache=None;self.authorization_vin=''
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
        products={k:p['label'] for k,p in self.catalog.products.items() if p['softwareId']==self.software.get()}
        self.options(self.product_box,self.product,products);self.select_product()

    def select_product(self):
        self.state.choose('product',self.product.get());self.build.set('');self.builds={}
        self.invalidate()
        try:
            if self.product.get() and self.version.get():
                rows=self.catalog.records(self.product.get(),self.version.get(),True)
                self.builds={r['buildId']:r for r in rows if self.other.get() or r['window']=='当前' or r['kind']=='experimental'}
            labels={k:(r['window']+' '+r['status']+' / '+k) for k,r in self.builds.items()}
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
        else:
            s=self.catalog.software.get(self.software.get(),{})
            system=next((v for v in s.get('systems',[]) if v['version']==self.version.get()),{})
            self.show(system.get('reason','没有匹配的已接收软件包。可查找组合或复制构建需求，不会自动构建。'))
        self.sync_buttons()

    def selected_authorization(self):
        item=self.builds.get(self.build.get())
        if not item or not self.authorization_cache or self.vin.get().strip().upper()!=self.authorization_vin:
            return None
        from authorization_lookup import decision
        plan=decision(self.authorization_cache,item)
        matches=[r for r in self.authorization_cache['records'] if r['enhancementId']==item['enhancementId'] and r['author']==item.get('author')]
        plan['canRetrieve']=bool(len(matches)==1 and matches[0]['state']!='conflict' and matches[0]['fileCount'] and item.get('activationMode')=='vin')
        if len(matches)==1 and not matches[0]['fileCount']:
            plan['retrievalReason']='已有授权登记，但本机缺少原码文件；请恢复原文件，不会补发。'
        return plan

    def sync_buttons(self):
        if not hasattr(self,'confirm_button'): return
        item=self.builds.get(self.build.get(),{})
        self.delivery_button.configure(state='normal' if not self.busy and item.get('available') else 'disabled')
        self.open_button.configure(state='normal' if not self.busy and self.state.preview and not self.auth else 'disabled')
        plan=self.selected_authorization()
        action=plan['action'] if plan else None
        retrieve=bool(plan and plan.get('canRetrieve'))
        vin=bool(self.vin.get().strip())
        auth_text='预览已有原码（只读）' if retrieve else (
            '测试签发预览' if action=='new' and item.get('testOnly') else
            {'reuse':'原码文件缺失','new':'首次授权预览','blocked':'先处理授权关联'}.get(action,
                '查询并预览授权' if vin else '先填写VIN'))
        self.auth_button.configure(text=auth_text,state='normal' if not self.busy and self.service and vin and (retrieve or (item.get('signable') and action not in ('blocked','reuse'))) else 'disabled')
        hint={'reuse':'已授权，沿用原码','new':'未登记，需首次授权','blocked':'授权资料需核对，禁止签发'}.get(action,'')
        if retrieve:hint='已有原码可只读取回；不新签、不改台账'
        elif plan and plan.get('retrievalReason'):hint=plan['retrievalReason']
        if item.get('testOnly') and item.get('signable'):
            hint='测试包允许签发VIN激活码，但该构建仍未正式验收'+(('；'+hint) if hint else '')
        if vin and item and not item.get('signable'):hint+=('；' if hint else '')+'当前软件包禁止首次签发；已有原码可独立查询取回'
        if item.get('activationMode')=='none':hint='所选包免激活（none），无需VIN授权；不提供授权码取回或签发。'
        self.authorization_hint.set(('当前车机系统 '+self.version.get()+' / '+item['label']+'：'+hint) if hint else '')
        plans=self.auth.get('authorization',{}) if self.auth else {}
        blocked=any(p['action']=='blocked' for p in plans.values())
        reuse=bool(plans) and all(p['action']=='reuse' for p in plans.values())
        confirm_text=('先处理授权关联' if blocked else ('确认复用原授权' if reuse else '确认首次签发')) if self.auth else {
            'reuse':'等待原授权预览','new':'等待首次授权预览','blocked':'先处理授权关联'}.get(action,'请先查询并预览授权')
        if self.auth and not reuse and any(i.get('testOnly') for i in self.auth.get('items',[])):
            confirm_text='确认测试签发'
        if self.existing_authorization:confirm_text='只读查看原码，无需签发'
        self.confirm_button.configure(text=confirm_text,
            state='normal' if not self.busy and self.auth and self.state.preview and not blocked else 'disabled')
        if not self.service:self.vin_lookup_button.configure(state='disabled')
        self.copy_button.configure(state='normal' if not self.busy and self.results else 'disabled')
        self.open_authorization_button.configure(state='normal' if not self.busy and self.latest_authorization_file else 'disabled')

    def set_busy(self,busy):
        self.busy=busy
        for c in self.controls: c.configure(state='disabled' if busy else ('readonly' if c in self.boxes else 'normal'))
        if busy: self.progress.start(12)
        else: self.progress.stop()
        self.sync_buttons()

    def show(self,text):
        self.output.configure(state='normal');self.output.delete('1.0','end');self.output.insert('1.0',text);self.output.configure(state='disabled')

    def start(self,kind,work):
        if self.busy: return
        generation=self.state.generation
        self.state.preview=None;self.results=[];self.lookup_result=None;self.request_view=None;self.set_busy(True)
        self.existing_authorization=None;self.latest_authorization_file=None
        self.status.set({'execute':'正在处理原授权事务…','lookup':'正在按VIN查询已有包型…','pending':'正在核对历史资料与台账的对应关系…'}.get(kind,'正在核对制品…'))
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
        self.authorization_cache=None;self.authorization_vin=''
        self.invalidate();vin=self.vin.get()
        self.start('lookup',lambda:self.service.lookup_vin(vin))

    def sync_pending(self):
        if not self.service:return
        self.authorization_cache=None;self.authorization_vin=''
        self.invalidate()
        self.start('pending',self.service.sync_pending)

    def preview_auth(self):
        if not self.service: return
        plan=self.selected_authorization()
        if plan and plan.get('canRetrieve'):
            vin,product,version=self.vin.get(),self.product.get(),self.version.get()
            self.auth=None
            self.start('existing',lambda:self.service.existing_authorization(vin,product,version))
            return
        if plan and plan['action']=='reuse':
            self.status.set(plan.get('retrievalReason','请先恢复并核对原授权文件；本操作不会补发。'));return
        if plan and plan['action']=='blocked':
            self.status.set(plan['reason']);return
        product,version,build=self.product.get(),self.version.get(),self.build.get()
        vin,alias,note=self.vin.get(),self.alias.get(),self.note.get()
        self.auth=None
        self.start('auth',lambda:self.service.preview(vin,[product],alias,note,version,{product:build}))

    def execute(self):
        if self.busy or not self.auth or not self.state.preview: return
        if any(p['action']=='blocked' for p in self.auth.get('authorization',{}).values()):return
        from app import preview_text
        test_only=any(i.get('testOnly') for i in self.auth.get('items',[])) and not all(
            p.get('action')=='reuse' for p in self.auth.get('authorization',{}).values())
        title='确认测试签发' if test_only else '确认首次授权 / 明确恢复'
        if not messagebox.askyesno(title,preview_text(self.auth)+'\n\n将按原增强包身份处理并登记唯一台账，是否继续？',parent=self.window): return
        snapshot=self.auth
        self.start('execute',lambda:self.service.execute(snapshot))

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
            self.invalidate();self.options(self.software_box,self.software,{k:s['label'] for k,s in self.catalog.selectable_software.items()})
            self.select_software()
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
                    self.set_busy(False);continue
                if kind=='error': self.fail(value)
                elif kind=='lookup':
                    self.lookup_result=value;self.auth=None;self.state.preview=None
                    self.authorization_cache=value;self.authorization_vin=self.vin.get().strip().upper()
                    self.render();self.update_pending(value['pending'])
                    self.status.set('查询完成')
                elif kind=='pending':
                    self.update_pending(value)
                    self.show('历史资料关联核对完成。\n\n'+str(value['matched'])+'项已唯一对应原台账，'+str(value['unresolved'])+'项仍待关联。\n只更新原待关联清单的对应关系；原文件、激活码和正式台账均保持。')
                    self.status.set('关联状态已同步到原清单；没有补账或发码。')
                elif kind=='auth':
                    from app import preview_text
                    self.authorization_cache=value['vinLookup'];self.authorization_vin=self.vin.get().strip().upper()
                    self.auth=value;self.state.accept(generation,value);self.render();self.update_pending(value['vinLookup']['pending']);self.status.set('预览完成，请核对授权处理方式。')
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
                    self.status.set('软件包核对完成，可打开目录。')
                    if kind=='open':
                        try: os.startfile(str(Path(value['aep']).parent))
                        except OSError as error: self.fail(error)
                self.set_busy(False)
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
