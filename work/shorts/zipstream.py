"""Extrait en flux, depuis le zip Dropbox (fichiers stockés), seulement les rushes voulus.
Usage : curl -sL "<lien dl=1>" | python3 -I zipstream.py <dossier_sortie> _0751_ _0769_ ..."""
import sys,struct,re
want=[w.encode() for w in sys.argv[2:]]; out=sys.argv[1]
r=sys.stdin.buffer
def rd(n):
    b=b''
    while len(b)<n:
        c=r.read(n-len(b))
        if not c: raise EOFError
        b+=c
    return b
buf=rd(4)
while True:
    if buf!=b'PK\x03\x04':
        print('end/sig',buf.hex(),flush=True); break
    h=rd(26); n,e=struct.unpack('<HH',h[22:26]); name=rd(n); rd(e)
    m=re.search(rb'_MP4_(\d+)_',name); size=int(m.group(1)) if m else struct.unpack('<I',h[14:18])[0]
    hit=[w for w in want if w in name]
    print(name.decode(errors='replace'),size,'KEEP' if hit else '',flush=True)
    o=open(out+'/'+name.decode().split('/')[-1],'wb') if hit and size else None
    left=size
    while left:
        c=r.read(min(left,1<<22))
        if not c: raise EOFError
        if o:o.write(c)
        left-=len(c)
    if o:o.close()
    if h[2]&8 and size:
        d=rd(4)
        rd(12 if d==b'PK\x07\x08' else 8)
        if d!=b'PK\x07\x08': pass
    buf=rd(4)
    if want and all(any(w in x for x in []) for w in want): pass
