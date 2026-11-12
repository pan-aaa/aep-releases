from pathlib import Path
ROOT=Path(__file__).resolve().parent/'candidate/project'
p=ROOT/'scripts/regenerate_features.py'
t=p.read_text('utf-8')
old='''        result = subprocess.run(command, cwd=work, env=env, capture_output=True)'''
new='''        # Isolated Windows path adapter: retain original argv in the receipt, shorten only
        # paths inside this frozen project to avoid CreateProcess's 32767-char limit.
        executed = [os.path.relpath(arg, work) if os.path.isabs(arg) and Path(arg).is_relative_to(ROOT)
                    else arg for arg in command]
        result = subprocess.run(executed, cwd=work, env=env, capture_output=True)'''
assert t.count(old)==1
t=t.replace(old,new).replace('"argv": command, "exitCode": result.returncode','"argv": command, "executedArgv": executed, "exitCode": result.returncode')
p.write_text(t,'utf-8')
print('Only isolated generator path handling changed; Java/config/tool hashes retained.')
