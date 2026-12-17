import queue
import threading
import tkinter as tk
from tkinter import messagebox, ttk
from pathlib import Path

import center_theme as theme
from alias_maintenance import AliasMaintenance
from app import safe_error


class AliasEditor:
    def __init__(self,owner):
        self.owner=owner;self.service=AliasMaintenance(owner.service)
        self.rows={};self.plan=None;self.busy=False;self.results=queue.Queue()
        self.window=tk.Toplevel(owner.window,bg=theme.BASE)
        self.window.title('发码中心   /   使用人维护')
        self.window.transient(owner.window);self.window.minsize(620,450)
        self.window.geometry(f"{min(840,self.window.winfo_screenwidth()-40)}x{min(560,self.window.winfo_screenheight()-90)}")
        self.window.protocol('WM_DELETE_WINDOW',self.close)
        self.window.grab_set()
        self.name=tk.StringVar();self.search=tk.StringVar(value=owner.vin.get().strip()[-6:])
        self.missing=tk.BooleanVar(value=not self.search.get());self.status=tk.StringVar()
        self.detail=tk.StringVar(value='选中一条记录，填写新的使用人。')
        body=ttk.Frame(self.window,padding=10,style='Page.TFrame');body.pack(fill='both',expand=True)
        footer=ttk.Frame(body,style='Page.TFrame');footer.pack(side='bottom',fill='x')
        actions=ttk.Frame(footer,padding=10);actions.pack(fill='x')
        ttk.Label(actions,text='新使用人',foreground=theme.AMBER).pack(side='left')
        self.entry=ttk.Entry(actions,textvariable=self.name,width=12,font=(theme.FONT,10));self.entry.pack(side='left',fill='x',expand=True,padx=8)
        self.preview=ttk.Button(actions,text='预览变更',command=self.prepare);self.preview.pack(side='left')
        self.save=ttk.Button(actions,text='确认更新这 1 条',style='Accent.TButton',command=self.apply,state='disabled')
        self.save.pack(side='left',padx=(8,0))
        information=ttk.Label(footer,textvariable=self.detail,wraplength=560,padding=(12,6),foreground=theme.MUTED)
        information.pack(fill='x')
        status=ttk.Label(footer,textvariable=self.status,background=theme.BASE,foreground=theme.CYAN,padding=(0,6))
        status.pack(fill='x');footer.bind('<Configure>',lambda event:[label.configure(wraplength=max(250,event.width-28)) for label in (information,status)])
        head=ttk.Frame(body,padding=12);head.pack(fill='x',pady=(0,8))
        ttk.Label(head,text='使用人维护',style='Title.TLabel').pack(side='left')
        self.refresh=ttk.Button(head,text='刷新',command=self.reload,width=5);self.refresh.pack(side='right')
        self.filter=ttk.Checkbutton(head,text='只看待补',variable=self.missing,command=self.populate);self.filter.pack(side='right',padx=8)
        self.find=ttk.Entry(head,textvariable=self.search,width=14,font=(theme.FONT,10));self.find.pack(side='right')
        ttk.Label(head,text='尾号 / 姓名',style='Hint.TLabel').pack(side='right',padx=6)
        grid=ttk.Frame(body);grid.pack(fill='both',expand=True,pady=(0,8))
        columns={'行':45,'VIN 尾号':85,'车型':115,'原交付版本':110,'包型':185,'使用人':100}
        self.table=ttk.Treeview(grid,columns=list(columns),show='headings',selectmode='browse',height=4)
        for column,width in columns.items():
            self.table.heading(column,text=column);self.table.column(column,width=width,minwidth=35,anchor='center')
        self.table.tag_configure('empty',foreground=theme.AMBER)
        scroll=ttk.Scrollbar(grid,command=self.table.yview);scroll.pack(side='right',fill='y')
        self.table.configure(yscrollcommand=scroll.set);self.table.pack(side='left',fill='both',expand=True)
        self.table.bind('<<TreeviewSelect>>',self.select)
        self.search.trace_add('write',lambda *_:self.populate())
        self.name.trace_add('write',lambda *_:self.invalidate())
        self.reload()

    def invalidate(self):
        self.plan=None;self.save.configure(state='disabled')
        self.detail.set('仅更新所选授权的使用人、文件名和活动回执。原码和交付版本保持不变。')

    def populate(self):
        self.invalidate();self.name.set('');self.table.delete(*self.table.get_children())
        query=self.search.get().strip().casefold()
        for key,row in self.rows.items():
            if self.missing.get() and row['alias'].strip():continue
            if query and query not in row['tail'].casefold() and query not in row['alias'].casefold():continue
            values=(key,row['tail'],row['vehicle'],row['version'] or '未记录',row['package'],row['alias'] or '待补填')
            self.table.insert('','end',iid=key,values=values,tags=() if row['alias'] else ('empty',))
        total=len(self.table.get_children())
        self.status.set(f'显示 {total} 条。请按行号、车型与包型核对，尾号可能重复。' if total else '没有匹配记录。可取消「只看待补」或清空搜索。')

    def select(self,event=None):
        if self.busy:return
        keys=self.table.selection();self.name.set(self.rows[keys[0]]['alias'] if keys else '')

    def reload(self):
        self.invalidate()
        if self.service.journal.exists():
            if messagebox.askyesno('恢复使用人维护','检测到未完成的使用人更新。继续原事务并核对结果？',default='no',parent=self.window):
                self.run('resume',self.service.resume);return
            self.status.set('已保留恢复资料，点击刷新可继续。');return
        self.run('list',self.service.records)

    def prepare(self):
        keys=self.table.selection()
        if not keys:self.status.set('请先选择要维护的记录。');return
        row=self.rows[keys[0]];name=self.name.get()
        self.invalidate();self.run('preview',lambda:self.service.preview(row,name))

    def apply(self):
        plan=self.plan
        if not plan or self.busy:return
        if not messagebox.askyesno('确认更新使用人',self.detail.get()+'\n\n确认只更新这一条？',default='no',parent=self.window):
            self.owner.activity.record('alias_update','cancelled',self.request_id);return
        self.run('apply',lambda:self.service.apply(plan))

    def run(self,kind,work):
        if self.busy:return
        self.busy=True;self.status.set('正在核对原记录…' if kind in ('list','preview') else '正在更新，请等待核对完成…')
        self.request_id=self.owner.activity.record('alias_update',kind+'_started',self.request_id if kind=='apply' else '')
        for widget in (self.entry,self.find,self.preview,self.refresh,self.filter,self.save):widget.configure(state='disabled')
        self.table.state(['disabled']);self.table.configure(selectmode='none')
        def worker():
            try:self.results.put((kind,work()))
            except Exception as error:self.results.put(('error',error))
        threading.Thread(target=worker,name='alias-maintenance',daemon=False).start()
        self.window.after(50,self.poll)

    def poll(self):
        try:kind,value=self.results.get_nowait()
        except queue.Empty:self.window.after(50,self.poll);return
        self.busy=False
        for widget in (self.entry,self.find,self.preview,self.refresh,self.filter):widget.configure(state='normal')
        self.table.state(['!disabled']);self.table.configure(selectmode='browse')
        if kind=='error':
            self.invalidate();self.status.set(safe_error(value)+(' 点击刷新可继续恢复。' if self.service.journal.exists() else ''))
            self.owner.activity.record('alias_update','failed',self.request_id,error=value);return
        if kind=='list':
            self.rows={str(row['row']):row for row in value};self.populate()
        elif kind=='preview':
            row=value['selection'];self.plan=value
            self.detail.set(f"第 {row['row']} 行  /  {row['vehicle']}  /  {row['package']}  /  {value['version']}    {value['previous'] or '未填写'} → {value['name']}\n"
                            f"原文件    {Path(value['source']).name}\n新文件    {Path(value['target']).name}")
            self.status.set('请核对上方文件名和姓名，确认后才写入。');self.save.configure(state='normal')
        else:
            self.owner.authorization_cache=None;self.owner.authorization_vin='';self.owner.latest_authorization_file=None
            self.owner.invalidate();self.owner.status.set('使用人、台账及交付文件已核对。请重新查询。')
            self.owner.activity.record('alias_update',kind+'_verified',self.request_id)
            messagebox.showinfo('使用人更新完成','已核对台账、回执和文件名，原码内容未变。',parent=self.window)
            self.missing.set(False);self.search.set('');self.reload();return
        self.owner.activity.record('alias_update',kind+'_displayed',self.request_id)

    def close(self):
        if self.busy:self.status.set('请等待本次操作结束。');return
        self.window.destroy()
