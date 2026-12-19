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
FIELD='#091b2d'
FONT='Microsoft YaHei UI'


def install(window):
    if not hasattr(window,'center_scaling'):
        window.center_scaling=float(window.tk.call('tk','scaling'))
    window.tk.call('tk','scaling',window.center_scaling*.9)
    window.configure(bg=BASE)
    style=ttk.Style(window)
    style.theme_use('clam')
    style.configure('.',font=(FONT,9),background=PANEL,foreground=TEXT,bordercolor=EDGE,
                    lightcolor=EDGE,darkcolor=EDGE,focuscolor=CYAN,selectbackground=ACTIVE,selectforeground=TEXT)
    style.configure('Page.TFrame',background=BASE)
    style.configure('Bar.TFrame',background=NAVY)
    style.configure('Bar.TLabel',background=NAVY,foreground=MUTED,font=(FONT,9))
    style.configure('Hint.TLabel',foreground=MUTED,font=(FONT,9))
    style.configure('Title.TLabel',font=(FONT,12,'bold'))
    style.configure('TButton',background='#10394d',padding=(7,3),borderwidth=1,anchor='center',font=(FONT,9))
    for key,normal,hover,foreground,border in [('TButton','#10394d','#16425b',TEXT,RULE),
            ('Accent.TButton','#10435a','#164f63','#dffbff',CYAN),('Warm.TButton','#403729','#51442f','#ffe2b8','#8a704b'),
            ('Header.TButton',NAVY,ACTIVE,CYAN,RULE)]:
        style.configure(key,background=normal,foreground=foreground,bordercolor=border,lightcolor=normal,darkcolor=normal)
        colors=[('disabled','#10283c'),('pressed','#1c607a'),('active',hover)]
        style.map(key,background=colors,lightcolor=colors,darkcolor=colors,
                  bordercolor=[('disabled',EDGE),('active',CYAN)],foreground=[('disabled','#7c9aaf')])
    for key in ('TEntry','TCombobox'):
        style.configure(key,fieldbackground=FIELD,background=FIELD,bordercolor=RULE,lightcolor=FIELD,
                        darkcolor=FIELD,arrowcolor=CYAN,insertcolor=TEXT,padding=3,arrowsize=13)
        style.map(key,fieldbackground=[('readonly',FIELD),('disabled',PANEL)],foreground=[('disabled','#829fb4'),('readonly',TEXT)],
                  background=[('active',ACTIVE),('readonly',FIELD)],bordercolor=[('focus',CYAN)],
                  selectbackground=[('readonly',FIELD)],selectforeground=[('readonly',TEXT)])
    for option,value in [('background',FIELD),('foreground',TEXT),('selectBackground',ACTIVE),('selectForeground',CYAN),('font',(FONT,10))]:
        window.option_add('*TCombobox*Listbox.'+option,value)
    style.configure('TCheckbutton',indicatorbackground=FIELD,indicatorforeground=CYAN,indicatormargin=5)
    style.map('TCheckbutton',background=[('active',PANEL)],foreground=[('active',CYAN),('disabled',MUTED)],
              indicatorbackground=[('selected',CYAN)],indicatorforeground=[('selected',BASE)])
    style.configure('Vertical.TScrollbar',background=RULE,troughcolor=BASE,arrowcolor=MUTED,arrowsize=11)
    style.map('Vertical.TScrollbar',background=[('active',ACTIVE),('pressed',ACTIVE)])
    style.configure('Horizontal.TProgressbar',background=CYAN,troughcolor=EDGE,borderwidth=0,thickness=3)
    style.configure('Treeview',fieldbackground=FIELD,background=FIELD,rowheight=max(26,window.winfo_pixels('14p')),foreground=TEXT)
    style.configure('Treeview.Heading',background=ACTIVE,foreground=CYAN,font=(FONT,9),padding=3)
    style.map('Treeview.Heading',background=[('active',RULE)])
    style.map('Treeview',background=[('selected',ACTIVE)],foreground=[('selected',CYAN)])


def rounded(canvas,left,top,right,bottom,radius,fill,edge):
    canvas.create_polygon(left+radius,top,right-radius,top,right,top,right,top+radius,
        right,bottom-radius,right,bottom,right-radius,bottom,left+radius,bottom,left,bottom,
        left,bottom-radius,left,top+radius,left,top,smooth=True,splinesteps=20,fill=fill,outline=edge)


def banner(parent):
    canvas=tk.Canvas(parent,bg=NAVY,height=62,width=1,highlightthickness=0)
    canvas.pack(fill='x')
    def paint(event):
        canvas.delete('all')
        width=event.width
        for index in range(4):
            points=[]
            for offset in range(0,281,8):
                position=offset/280
                level=22+index*5-28*(1+math.tanh(4*(position-.54-index*.025)))/2
                points.extend((width-270+offset,level))
            canvas.create_line(points,fill=['#10394d','#16425b','#19506a','#1c607a'][index],width=1.2)
        canvas.create_line(18,15,37,15,fill=CYAN,width=2,capstyle='round')
        canvas.create_text(45,15,text='哪吒 L  /  S 猎装',fill=CYAN,anchor='w',font=(FONT,-11,'bold'))
        canvas.create_text(18,41,text='发码中心',fill=TEXT,anchor='w',font=(FONT,-23,'bold'))
        if width>760:canvas.create_text(135,43,text='多窗口桌面增强',anchor='w',fill=MUTED,font=(FONT,-11))
        canvas.create_line(18,54,width-18,54,fill=RULE,width=1)
    canvas.bind('<Configure>',paint)
    return canvas


def panel(parent,number,title,accent=CYAN):
    outer=tk.Frame(parent,bg=BASE)
    outer.pack(fill='x',pady=(0,7))
    surface=tk.Canvas(outer,bg=BASE,highlightthickness=0)
    surface.place(relwidth=1,relheight=1)
    def redraw(event):
        surface.delete('all')
        rounded(surface,1,1,event.width-2,event.height-2,13,PANEL,EDGE)
    surface.bind('<Configure>',redraw)
    content=ttk.Frame(outer)
    content.pack(fill='x',padx=12,pady=7)
    header=ttk.Frame(content);header.pack(fill='x',pady=(0,3))
    ttk.Label(header,text=number,style='Title.TLabel',foreground=accent).pack(side='left',padx=(0,9))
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
        focused=self.focus_get()==self or bool(event and event.type==tk.EventType.Enter)
        edge='#39869b' if active else (CYAN if focused else RULE)
        rounded(self,1,1,width-2,50,9,'#0b233b' if active else FIELD,edge)
        self.create_oval(12,19,26,33,outline=CYAN if active else MUTED,width=1)
        if active:self.create_oval(16,23,22,29,fill=CYAN,outline=CYAN)
        self.create_text(37,16,anchor='w',text=self.vehicle['label'],fill=TEXT,font=(FONT,-15,'bold'))
        self.create_text(37,36,anchor='w',text='  /  '.join('V'+version for version in self.versions),fill=MUTED,font=(FONT,-11))
        self.create_text(width-12,17,anchor='e',text=self.vehicle['platform'],fill=MUTED,font=(FONT,-11))
