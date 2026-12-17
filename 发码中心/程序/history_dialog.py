import tkinter as tk
from tkinter import ttk, messagebox

import center_theme as theme


class HistoryDialog:
    def __init__(self,owner,mode):
        self.owner=owner
        self.linking=mode=='links'
        self.vin=owner.vin.get().strip()
        self.vehicle=owner.vehicle
        self.model=owner.catalog.data.get('vehicles',{}).get(self.vehicle,{}).get('label','')
        self.rows={};self.snapshot='';self.action=''
        self.window=tk.Toplevel(owner.window,bg=theme.BASE)
        self.window.transient(owner.window)
        title='历史码关联' if self.linking else '清除错发包 / 恢复'
        self.window.title('发码中心  /  '+title)
        self.window.geometry(f'{min(880,owner.window.winfo_screenwidth()-40)}x{min(450,owner.window.winfo_screenheight()-80)}')
        self.window.minsize(580,380)
        self.window.protocol('WM_DELETE_WINDOW',self.close)
        self.window.grab_set()
        body=ttk.Frame(self.window,padding=10,style='Page.TFrame');body.pack(fill='both',expand=True)
        header=ttk.Frame(body,padding=9);header.pack(fill='x',pady=(0,7))
        self.title=tk.StringVar(value=title)
        ttk.Label(header,textvariable=self.title,style='Title.TLabel',foreground=theme.CYAN).pack(side='left')
        self.refresh=ttk.Button(header,text='刷新',width=7,command=self.load);self.refresh.pack(side='right')
        actions=ttk.Frame(body,padding=10);actions.pack(side='bottom',fill='x')
        self.apply=ttk.Button(actions,text='关联所选记录' if self.linking else '清除所选错发包',style='Accent.TButton',command=self.submit)
        self.apply.pack(side='right')
        self.back=ttk.Button(actions,text='返回',command=self.close);self.back.pack(side='right',padx=8)
        self.notice=tk.StringVar();self.detail=tk.StringVar()
        for variable,color in ((self.notice,theme.AMBER),(self.detail,theme.TEXT)):
            label=ttk.Label(body,textvariable=variable,foreground=color,background=theme.BASE,padding=(5,6),wraplength=540)
            label.pack(side='bottom',fill='x')
            label.bind('<Configure>',lambda event,widget=label:widget.configure(wraplength=max(300,event.width-18)))
        grid=ttk.Frame(body);grid.pack(fill='both',expand=True)
        columns={'VIN 尾号':80,'车型':110,'包型':220,'版本':75,'使用人':95,'台账行':70,'状态':105}
        self.table=ttk.Treeview(grid,columns=list(columns),show='headings',height=4,selectmode='browse')
        for column,width in columns.items():
            self.table.heading(column,text=column);self.table.column(column,anchor='center',width=width,minwidth=width-10)
        for tag,color in [('attention',theme.AMBER),('resolved',theme.CYAN)]:self.table.tag_configure(tag,foreground=color)
        vertical=ttk.Scrollbar(grid,command=self.table.yview)
        horizontal=ttk.Scrollbar(grid,orient='horizontal',command=self.table.xview)
        horizontal.pack(side='bottom',fill='x');vertical.pack(side='right',fill='y')
        self.table.configure(yscrollcommand=vertical.set,xscrollcommand=horizontal.set)
        self.table.pack(side='left',fill='both',expand=True)
        self.table.bind('<<TreeviewSelect>>',self.select)
        self.window.bind('<Escape>',lambda event:self.close())

    def run(self,kind,work):
        self.action='';self.rows.clear();self.table.delete(*self.table.get_children())
        self.detail.set('正在核对原文件和台账…');self.notice.set('')
        for button in (self.apply,self.back,self.refresh):button.configure(state='disabled')
        self.owner.start(kind,work)

    def load(self):
        if self.linking:self.run('links',self.owner.service.pending_view)
        elif self.owner.service.store.vehicle_journal.exists():
            if messagebox.askyesno('继续处理错发包','上次移动文件或更新回执时中断。确认按原计划继续？仅原 VIN 可以继续。',default='no',parent=self.window):
                self.run('vehicle_resume',lambda:self.owner.service.resume_vehicle(self.vin))
            else:
                self.action='';self.apply.configure(state='disabled')
                self.detail.set('已保留恢复资料。请用原 VIN 点击「刷新」继续。')
                self.owner.activity.record('vehicle_resume','cancelled')
        else:self.run('vehicle_history',lambda:self.owner.service.lookup_vin(self.vin))

    def finish(self,kind,value):
        self.back.configure(state='normal');self.refresh.configure(state='normal')
        if kind=='error':
            from app import safe_error
            self.detail.set(safe_error(value))
            pending=not self.linking and self.owner.service.store.vehicle_journal.exists()
            self.notice.set('已保留恢复资料，请用原 VIN 点击「刷新」继续。' if pending else '请刷新后核对。');return
        self.snapshot=value['snapshot']
        if self.linking:
            self.title.set('历史码关联 · 所有车辆')
            labels={'linked':'已关联','ready':'可关联','unresolved':'缺授权行','conflict':'需核对'}
            for entry in value['items']:
                self.add(entry,entry['tail'],entry['vehicle'],entry['version'],entry['row'],labels[entry['state']],
                         'link' if entry['state']=='ready' else '',entry['reason'])
            message='已关联所选记录，台账和原码未改动。' if kind=='link' else '只能关联授权编号、车型包型和原码都匹配的唯一台账行。'
        else:
            self.title.set(value['vehicle']+'  /  保留车型  '+self.model)
            for entry in value['records']:
                action=''
                if entry.get('corrected'):
                    action='restore';state='已归档' if entry['archived'] else '已移除'
                    reason=('原码已移入「台账已移除」。恢复会还原原目录和文件名。' if entry['archived'] else '原码未确认归档，恢复前将核对原文件。')+'恢复后重新核对车型。'
                elif entry.get('vehicle')!=self.vehicle and any(record.get('corrected') and record['corrected']!=self.vehicle for record in value['records']):
                    state='需核对';reason='已有的车型更正与本次所选车型不同。请核实原标记，必要时先恢复。'
                elif entry.get('vehicle')==self.vehicle:
                    state='保留';reason='只可清除其他车型的误发包。同车型不同 ID 可分别发码，无需清除已有包。同一 ID 请取回原码。'
                elif not entry.get('editable'):
                    state='需核对';reason='未找到唯一且一致的授权行和已完成回执，暂时不能清除。'
                else:
                    action='exclude';state='其他车型';reason='清除后，原码文件会移到「激活码/台账已移除」，文件名前加「台账已移除_」。'
                self.add(entry,value['vehicle'].split()[-1],entry['vehicleLabel'],entry['deliveryVersion'],
                         '、'.join(map(str,entry['ledgerRows'])),state,action,reason)
            message={'exclude':'错发码已改名并归档，车型核对已刷新。','restore':'已恢复原文件名、原目录和记录。',
                     'vehicle_resume':'已完成上次的文件移动和回执核对。'}.get(kind,'请先确认实际车型。清除可撤销，已发出的离线码不会远程失效。')
        self.notice.set(message)
        if self.rows:
            chosen=next((key for key,(_,action,_) in self.rows.items() if action in ('link','exclude')),next(iter(self.rows)))
            self.table.selection_set(chosen);self.table.see(chosen);self.select()
        else:self.detail.set('没有可显示的历史记录。')

    def add(self,entry,tail,vehicle,version,number,state,action,reason):
        key=str(len(self.rows))
        tag='resolved' if state in ('已关联','已归档','已移除','保留') else 'attention'
        values=(tail,vehicle,entry['label'],version or '未记录',entry.get('alias') or '—',number or '—',state)
        self.table.insert('','end',iid=key,values=values,tags=(tag,))
        description=f"{vehicle} · {entry['label']}  /  台账{('第 '+str(number)+' 行') if number else '未对应'}\n{reason}"
        self.rows[key]=(entry,action,description)

    def select(self,event=None):
        keys=self.table.selection()
        if not keys or keys[0] not in self.rows:
            self.action='';self.apply.configure(state='disabled');return
        self.entry,self.action,description=self.rows[keys[0]]
        self.detail.set(description)
        label='关联所选记录' if self.linking else ('恢复所选记录' if self.action=='restore' else '清除所选错发包')
        if not self.linking and not self.action and self.entry.get('vehicle')==self.vehicle:label='同车型 · 保留'
        self.apply.configure(text=label,state='normal' if self.action else 'disabled')

    def submit(self):
        if self.owner.busy or not self.action:return
        entry,action,snapshot=self.entry,self.action,self.snapshot
        if self.linking:
            prompt=f"VIN 尾号 {entry['tail']} · {entry['label']}\n确认关联到台账第 {entry['row']} 行？"
        else:
            verb='恢复' if action=='restore' else '清除'
            prompt=(f"{self.title.get()}\n{self.detail.get()}\n\n确认{verb}这笔记录？\n"
                    '同车型可办理多个不同 ID，每个 VIN 和 ID 只发一码。\n台账和原码保留，已交付的码不会远程失效。')
        if not messagebox.askyesno(self.apply.cget('text'),prompt,default='no',parent=self.window):
            self.owner.activity.record(action,'cancelled',self.owner.request_id);return
        if self.linking:self.run('link',lambda:self.owner.service.link_pending(entry['index'],snapshot))
        else:self.run(action,lambda:self.owner.service.correct_vehicle(self.vin,self.vehicle,entry['scope'],snapshot,restore=action=='restore'))

    def close(self):
        if self.owner.busy:return
        self.window.destroy();self.owner.history_dialog=None
