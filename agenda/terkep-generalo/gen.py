import json, gzip, math, html, sys
NET='/home/user/transportlocal.ro-staging-/app/resources/data/trafic/retea-v459.json'
OSM='/home/user/transportlocal.ro-staging-/deploy/osm/marosvasarhely-terkep.json.gz'
OUT=sys.argv[1]
d=json.load(open(NET)); osm=json.load(gzip.open(OSM)); S=d['stops']
NAVY='#122e60'; GREEN='#a2c73b'; WHITE='#ffffff'
SUB={'5','15','16C','19L','19P','21','23B'}
W,H=583,818
# map frame
MX0,MX1,MY0,MY1=30,553,150,650
lat0,lat1,lon0,lon1=46.497,46.598,24.497,24.650
k=math.cos(math.radians(46.55))
sc=min((MX1-MX0)/((lon1-lon0)*k),(MY1-MY0)/(lat1-lat0))
cx,cy=(lon0+lon1)/2,(lat0+lat1)/2; X0,Y0=(MX0+MX1)/2,(MY0+MY1)/2
def P(la,lo): return (X0+(lo-cx)*k*sc, Y0-(la-cy)*sc)
def simp(pts,eps):
    if len(pts)<3: return pts
    a,b=pts[0],pts[-1]; dx,dy=b[0]-a[0],b[1]-a[1]; L=math.hypot(dx,dy) or 1e-9
    i,dm=0,0
    for j in range(1,len(pts)-1):
        dd=abs((pts[j][0]-a[0])*dy-(pts[j][1]-a[1])*dx)/L
        if dd>dm: i,dm=j,dd
    if dm>eps: return simp(pts[:i+1],eps)[:-1]+simp(pts[i:],eps)
    return [a,b]
def pd(pts,eps=0.35):
    xy=simp([P(*p) for p in pts],eps)
    return 'M'+'L'.join('%.1f %.1f'%q for q in xy)
def inside(x,y,m=4): return -m<=x<=W+m and -m<=y<=H+m
minor=[];major=[]
for st in osm['streets']:
    hw=st['highway']
    if hw in('footway','pedestrian','path','cycleway','steps','track','service'): continue
    big=hw in('primary','secondary','trunk','tertiary')
    for g in st['geometry']:
        xy=[P(*p) for p in g]
        if not any(-20<=x<=W+20 and -20<=y<=H+20 for x,y in xy): continue
        (major if big else minor).append(pd(g))
city=[];sub=[]
for s in d['segs']:
    (city if set(s['l'])-SUB else sub).append(pd(s['p'],0.3))
M="<span style=\"font-family: 'Reddit Mono', 'Courier New', monospace; font-variant-numeric: tabular-nums;\">"
LAB=json.load(open('/home/user/terkep/labels.json'))
svg=[f'<svg aria-hidden="true" viewBox="0 0 {W} {H}" style="position: absolute; left: 0; top: 0; width: {W}px; height: {H}px; display: block;">',
 f'<path d="{" ".join(minor)}" stroke="#2c4a7e" stroke-width="0.9" fill="none" stroke-linecap="round" stroke-linejoin="round"/>',
 f'<path d="{" ".join(major)}" stroke="#45659b" stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"/>',
 f'<path d="{" ".join(sub)}" stroke="{GREEN}" stroke-width="2.4" fill="none" stroke-linecap="round" stroke-linejoin="round"/>',
 f'<path d="{" ".join(city)}" stroke="{WHITE}" stroke-width="2.4" fill="none" stroke-linecap="round" stroke-linejoin="round"/>']
divs=[]
for L in LAB:
    x,y=P(S[L['id']]['lat'],S[L['id']]['lon']) if 'id' in L else P(L['lat'],L['lon'])
    col=GREEN if L.get('sub') else WHITE
    tx,ty=(x+L.get('d',[8,-8])[0],y+L.get('d',[8,-8])[1]) if 'at' not in L else tuple(L['at'])
    if not inside(x,y,-6): x,y=None,None
    if x is not None: svg.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="4" fill="{NAVY}" stroke="{col}" stroke-width="2.2"/>')
    dx,dy=L.get('d',[8,-8]); al=L.get('a','l')
    if al=='l': pos=f'left: {tx-3:.0f}px; top: {ty-14:.0f}px; text-align: left;'
    elif al=='r': pos=f'left: {tx-177:.0f}px; top: {ty-14:.0f}px; width: 180px; text-align: right;'
    else: pos=f'left: {tx-90:.0f}px; top: {ty-14:.0f}px; width: 180px; text-align: center;'
    hu=f'<div lang="hu" style="color: {GREEN};">{L["hu"].replace("<M>",M).replace("</M>","</span>")}</div>' if L.get('hu') else ''
    divs.append(f'<div style="position: absolute; {pos} font-family: \'Instrument Sans\', Arial, sans-serif; font-weight: 600; font-size: 12px; line-height: 14px; white-space: nowrap;"><div style="display: inline-block; background: {NAVY}; padding: 0 3px; border-radius: 2px;"><div style="color: {WHITE};">{L["ro"].replace("<M>",M).replace("</M>","</span>")}</div>{hu}</div></div>')
svg.append('</svg>')
body=f'''<div style="position: relative; width: {W}px; height: {H}px; overflow: hidden; background: {NAVY};">
{chr(10).join(svg)}
{chr(10).join(divs)}
<div style="position: absolute; left: 40px; top: 44px; width: 500px;"><div style="font-family: 'Plus Jakarta Sans', Arial, sans-serif; font-weight: 700; font-size: 18px; line-height: 23px; white-space: nowrap;"><div style="color: #ffffff;">Toate liniile, o singură rețea</div><div lang="hu" style="color: {GREEN};">Minden járat egy hálózatban</div></div></div>
<div style="position: absolute; left: 40px; top: 712px; width: 500px;"><div style="display: flex; gap: 22px; font-family: 'Instrument Sans', Arial, sans-serif; font-weight: 600; font-size: 12px; line-height: 15px;"><div style="display: flex; align-items: center; gap: 8px;"><svg aria-hidden="true" viewBox="0 0 26 4" style="width: 26px; height: 4px; display: block;"><rect width="26" height="4" rx="2" fill="#ffffff"></rect></svg><span style="color: #ffffff;">Linii în oraș · <span lang="hu" style="color: {GREEN};">Városi járatok</span></span></div><div style="display: flex; align-items: center; gap: 8px;"><svg aria-hidden="true" viewBox="0 0 26 4" style="width: 26px; height: 4px; display: block;"><rect width="26" height="4" rx="2" fill="{GREEN}"></rect></svg><span style="color: #ffffff;">Spre localități · <span lang="hu" style="color: {GREEN};">Településekre</span></span></div></div>
<div style="margin-top: 10px; font-family: 'Instrument Sans', Arial, sans-serif; font-weight: 500; font-size: 12px; line-height: 15px; color: #b9c3d3;"><div>Date hartă: © contribuitorii OpenStreetMap</div><div lang="hu">Térképadatok: © OpenStreetMap-közreműködők</div></div></div>
</div>'''
doc=f'''<!doctype html>
<html lang="ro">
<head>
<meta charset="utf-8">
<title>Harta liniilor</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Instrument+Sans:wght@400;500;600&amp;family=Plus+Jakarta+Sans:wght@700;800&amp;family=Reddit+Mono:wght@500;600;700&amp;display=swap">
<style>
body{{margin:0}}
</style>
</helmet>
{body}
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{{"$preview": {{"width": {W}, "height": {H}}}}}'>
class Component extends DCLogic {{
renderVals() {{
return {{}};
}}
}}
</script>
</body>
</html>
'''
open(OUT,'w').write(doc); print(len(doc), len(minor), len(major))
