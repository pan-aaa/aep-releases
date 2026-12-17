import math
import tkinter as tk
from tkinter import ttk

BASE='#071623'
NAVY='#0b233b'
PANEL='#10283c'
EDGE='#26465c'
RULE='#305064'
TEXT='#f5faff'
MUTED='#afc9dc'
CYAN='#65e6f7'
AMBER='#ffc17d'
ACTIVE='#10435a'
FIELD='#0a1f31'
FONT='Microsoft YaHei UI'


def install(window):
    if not hasattr(window,'center_scaling'):
        window.center_scaling=float(window.tk.call('tk','scaling'))
    window.tk.call('tk','scaling',window.center_scaling*.9)
    window.configure(bg=BASE)
    style=ttk.Style(window)
    style.theme_use('clam')
    style.configure('.',font=(FONT,10),background=PANEL,foreground=TEXT,bordercolor=EDGE,
                    lightcolor=EDGE,darkcolor=EDGE,focuscolor=CYAN,selectbackground=ACTIVE,selectforeground=TEXT)
    style.configure('Page.TFrame',background=BASE)
    style.configure('Bar.TFrame',background=NAVY)
    style.configure('Bar.TLabel',background=NAVY,foreground=MUTED,font=(FONT,9))
    style.configure('Hint.TLabel',foreground=MUTED,font=(FONT,9))
    style.configure('Title.TLabel',font=(FONT,13,'bold'))
    style.configure('TButton',background='#193950',padding=(8,4),borderwidth=1,anchor='center',font=(FONT,10,'bold'))
    for key,normal,hover,foreground,border in [('TButton','#193950','#21516b',TEXT,RULE),
            ('Accent.TButton',CYAN,'#89f4fa',BASE,CYAN),('Warm.TButton',AMBER,'#ffdbac',BASE,AMBER),
            ('Header.TButton',NAVY,ACTIVE,CYAN,RULE)]:
        style.configure(key,background=normal,foreground=foreground,bordercolor=border,lightcolor=normal,darkcolor=normal)
        colors=[('disabled','#10283c'),('pressed','#38869c'),('active',hover)]
        style.map(key,background=colors,lightcolor=colors,darkcolor=colors,
                  bordercolor=[('disabled',EDGE),('active',CYAN)],foreground=[('disabled','#7c9aaf')])
    for key in ('TEntry','TCombobox'):
        style.configure(key,fieldbackground=FIELD,background=FIELD,bordercolor=RULE,lightcolor=FIELD,
                        darkcolor=FIELD,arrowcolor=CYAN,insertcolor=TEXT,padding=4,arrowsize=14)
        style.map(key,fieldbackground=[('readonly',FIELD),('disabled',PANEL)],foreground=[('disabled','#829fb4'),('readonly',TEXT)],
                  background=[('active',ACTIVE),('readonly',FIELD)],bordercolor=[('focus',CYAN)],
                  selectbackground=[('readonly',FIELD)],selectforeground=[('readonly',TEXT)])
    for option,value in [('background',FIELD),('foreground',TEXT),('selectBackground',ACTIVE),('selectForeground',CYAN),('font',(FONT,10))]:
        window.option_add('*TCombobox*Listbox.'+option,value)
    style.configure('TCheckbutton',indicatorbackground=FIELD,indicatorforeground=CYAN,indicatormargin=5)
    style.map('TCheckbutton',background=[('active',PANEL)],foreground=[('active',CYAN),('disabled',MUTED)],
              indicatorbackground=[('selected',CYAN)],indicatorforeground=[('selected',BASE)])
    style.configure('Vertical.TScrollbar',background=RULE,troughcolor=BASE,arrowcolor=MUTED,arrowsize=12)
    style.map('Vertical.TScrollbar',background=[('active',ACTIVE),('pressed',ACTIVE)])
    style.configure('Horizontal.TProgressbar',background=CYAN,troughcolor=EDGE,borderwidth=0,thickness=3)
    style.configure('Treeview',fieldbackground=FIELD,background=FIELD,rowheight=max(28,window.winfo_pixels('15p')),foreground=TEXT)
    style.configure('Treeview.Heading',background=ACTIVE,foreground=CYAN,font=(FONT,10,'bold'),padding=4)
    style.map('Treeview.Heading',background=[('active',RULE)])
    style.map('Treeview',background=[('selected',ACTIVE)],foreground=[('selected',CYAN)])


def rounded(canvas,left,top,right,bottom,radius,fill,edge):
    canvas.create_polygon(left+radius,top,right-radius,top,right,top,right,top+radius,
        right,bottom-radius,right,bottom,right-radius,bottom,left+radius,bottom,left,bottom,
        left,bottom-radius,left,top+radius,left,top,smooth=True,splinesteps=20,fill=fill,outline=edge)


def banner(parent):
    canvas=tk.Canvas(parent,bg=NAVY,height=68,width=1,highlightthickness=0)
    canvas.pack(fill='x')
    def paint(event):
        canvas.delete('all')
        width=event.width
        for index in range(6):
            points=[]
            for offset in range(0,321,4):
                position=offset/320
                level=38+index*5-44*(1+math.tanh(4*(position-.51-index*.022)))/2
                points.extend((width-320+offset,level))
            canvas.create_line(points,fill=['#16425b','#19506a','#1c607a','#20728a','#21819a','#2695a9'][index],width=1.5)
        canvas.create_line(20,16,46,16,fill=CYAN,width=3,capstyle='round')
        canvas.create_text(58,16,text='哪吒 L  /  S 猎装',fill=CYAN,anchor='w',font=(FONT,-13,'bold'))
        canvas.create_text(18,44,text='发码中心',fill=TEXT,anchor='w',font=(FONT,-26,'bold'))
        if width>760:canvas.create_text(141,47,text='多窗口桌面增强',anchor='w',fill=MUTED,font=(FONT,-13))
    canvas.bind('<Configure>',paint)
    return canvas


def panel(parent,number,title,accent=CYAN):
    outer=tk.Frame(parent,bg=BASE)
    outer.pack(fill='x',pady=(0,7))
    surface=tk.Canvas(outer,bg=BASE,highlightthickness=0)
    surface.place(relwidth=1,relheight=1)
    def redraw(event):
        surface.delete('all')
        rounded(surface,1,1,event.width-2,event.height-2,16,PANEL,EDGE)
    surface.bind('<Configure>',redraw)
    content=ttk.Frame(outer)
    content.pack(fill='x',padx=13,pady=9)
    header=ttk.Frame(content);header.pack(fill='x',pady=(0,4))
    ttk.Label(header,text=number,style='Title.TLabel',foreground=accent).pack(side='left',padx=(0,12))
    ttk.Label(header,text=title,style='Title.TLabel').pack(side='left')
    return content,header


class VehicleTile(tk.Canvas):
    def __init__(self,parent,vehicle,versions,command):
        super().__init__(parent,bg=PANEL,width=1,height=54,highlightthickness=0,takefocus=True,cursor='hand2')
        self.vehicle=vehicle;self.versions=versions;self.selected=False
        for event in ('<Configure>','<Enter>','<Leave>','<FocusIn>','<FocusOut>'):
            self.bind(event,self.paint)
        for event in ('<Button-1>','<space>','<Return>'):
            self.bind(event,lambda event:command())

    def paint(self,event=None):
        self.delete('all')
        width=self.winfo_width()
        if width<20:return
        active=self.selected
        edge=CYAN if active or self.focus_get()==self or (event and event.type==tk.EventType.Enter) else RULE
        rounded(self,1,1,width-2,52,10,ACTIVE if active else FIELD,edge)
        self.create_oval(13,20,27,34,outline=CYAN if active else MUTED,width=2)
        if active:self.create_oval(17,24,23,30,fill=CYAN,outline=CYAN)
        self.create_text(39,17,anchor='w',text=self.vehicle['label'],fill=CYAN if active else TEXT,font=(FONT,-16,'bold'))
        self.create_text(39,38,anchor='w',text='  /  '.join('V'+version for version in self.versions),fill=MUTED,font=(FONT,-12))
        self.create_text(width-13,18,anchor='e',text=self.vehicle['platform'],fill=CYAN if active else MUTED,font=(FONT,-12,'bold'))
