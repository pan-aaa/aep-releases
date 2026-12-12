from pathlib import Path
P=Path(__file__).resolve().parent
s=(P/'freeze_r2.py').read_text()
s=s.replace('D1-r2-source-freeze-v1','D1-r3a-source-freeze-v1').replace('SOURCE-FREEZE-r2.json','SOURCE-FREEZE-r3a.json').replace('musicChainMaxCharacters=968','musicChainMaxCharacters=1006')
exec(compile(s,str(__file__),'exec'),{'__file__':str(__file__),'__name__':'__main__'})
