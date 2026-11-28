#!/usr/bin/env python3
import argparse,hashlib,importlib.util,json,os,shutil,subprocess,sys,tempfile
from pathlib import Path
HERE=Path(__file__).resolve().parent
def sha(path):
 with open(path,'rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def main():
 p=argparse.ArgumentParser()
 p.add_argument('--stock',type=Path,required=True)
 p.add_argument('--android-root',type=Path,required=True)
 p.add_argument('--output',type=Path,required=True)
 a=p.parse_args();stock=a.stock.resolve();root=a.android_root.resolve();output=a.output.resolve()
 if output.exists() or output==stock or stock in output.parents:raise ValueError('Output must be new and outside the stock tree')
 manifest=json.loads((HERE/'ktm-file-manifest.json').read_text())
 edits=json.loads((HERE/'ktm-config-edits.json').read_text())
 errors=[name for name,v in manifest.items() if not (stock/name).is_file() or sha(stock/name)!=v['stock_sha256']]
 if errors:raise ValueError('Missing or unsupported stock files: '+', '.join(errors))
 sys.path.insert(0,str(root/'tools/extract-utils'))
 from extract_utils.file import File
 from extract_utils.fixups_blob import BlobFixupCtx
 spec=importlib.util.spec_from_file_location('ktm_camera_fixups',HERE/'ktm-fixups-reference.py')
 module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 fixups={}
 for keys,fn in module.blob_fixups.items():
  for key in keys if isinstance(keys,tuple) else (keys,):fixups[key]=fn
 patchelf=root/'prebuilts/extract-tools/linux-x86/bin/patchelf-0_18'
 if not patchelf.is_file():raise ValueError('Missing Android patchelf-0_18')
 output.parent.mkdir(parents=True,exist_ok=True)
 with tempfile.TemporaryDirectory(prefix='.ktm-camera-',dir=output.parent) as tmp:
  stage=Path(tmp)/'files'
  for name,v in manifest.items():
   dst=stage/name;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(stock/name,dst)
   rule=v['rule']
   if name in edits:
    data=dst.read_bytes()
    for e in reversed(edits[name]):
     start,end=e['start'],e['end']
     if data[start:end].hex()!=e['old']:raise ValueError(name+': input mismatch')
     data=data[:start]+bytes.fromhex(e['new'])+data[end:]
    dst.write_bytes(data)
   elif rule=='existing':fixups[name].run(BlobFixupCtx(str(HERE)),File(name),str(dst))
   elif rule=='soname':subprocess.run([str(patchelf),'--set-soname',dst.name,str(dst)],check=True)
   elif rule=='long_exposure':
    mapping=Path(tmp)/'symbols';mapping.write_text('ARC_PT_GetResult KTM_PT_GetResult\n')
    for op in (['--set-soname',dst.name],['--rename-dynamic-symbols',str(mapping)],['--add-needed','libktm_long_exposure_guard.so']):subprocess.run([str(patchelf),*op,str(dst)],check=True)
   if rule!='long_exposure' and sha(dst)!=v['target_sha256']:raise ValueError(name+': output hash mismatch')
   print(name+(': runtime validation pending' if rule=='long_exposure' else ': verified'))
  os.rename(stage,output)
 print('Output:',output)
if __name__=='__main__':
 try:main()
 except (ValueError,RuntimeError,OSError,ImportError,subprocess.CalledProcessError) as exc:print('Error:',exc,file=sys.stderr);sys.exit(1)
