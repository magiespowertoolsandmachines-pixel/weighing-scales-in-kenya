"""Guide cover pictures made only from our own product photos: python3 scripts/guide-covers.py"""
from PIL import Image, ImageChops, ImageDraw, ImageFilter
import os
R=os.path.join(os.path.dirname(__file__),'..','public');W,H=1200,675
T=[((222,241,241),(176,219,220)),((255,246,226),(255,226,166)),((228,236,244),(186,206,226)),((253,238,235),(247,204,197))]
C={'types-of-weighing-scales':(0,['platform-300kg-guard','constant-pole-scale','hannson-dial-scale']),
'30kg-vs-40kg-digital-weighing-scales':(1,['dt-580','constant-40kg-flat']),
'how-to-check-if-a-weighing-scale-is-accurate':(3,['fuzion-bx200','platform-300kg']),
'what-size-weighing-scale-do-i-need':(2,['sf-400-kitchen-scale','constant-40kg-flat','platform-600kg']),
'how-to-choose-a-crane-scale':(1,['crane-300kg-black-close','crane-500kg','mini-crane-200kg-close']),
'weighing-scale-calibration-costs-in-kenya':(0,['platform-300kg','constant-pole-scale']),
'digital-vs-mechanical-weighing-scales':(2,['dt-580','hannson-dial-scale']),
'how-to-maintain-a-weighing-scale':(0,['constant-40kg-flat','wireless-platform']),
'common-weighing-scale-problems':(3,['dt-610','platform-300kg-guard']),
'weighbridge-prices-in-kenya':(2,['floor-scale-1-tonne','platform-600kg']),
'where-to-buy-weighing-scales-in-kenya':(1,['kinlee-dt01','constant-pole-scale','crane-300kg-black']),
'best-weighing-scales-for-luggage':(2,['portable-hanging-scale-50kg','portable-hanging-scale-50kg-box']),
'how-to-spot-a-cheating-weighing-scale':(3,['constant-pole-scale','constant-40kg-flat']),
'best-weighing-scales-for-kitchen-and-baking':(1,['sf-400-kitchen-scale','dt-610']),
'platform-scale-vs-bench-scale':(0,['platform-600kg','dt-580']),
'how-to-choose-a-bathroom-weighing-scale':(3,['kinlee-dt01'])}
os.makedirs(R+'/guides',exist_ok=True)
for slug,(t,names) in C.items():
    a,b=T[t];g=Image.linear_gradient('L').resize((W,H));bg=Image.composite(Image.new('RGB',(W,H),b),Image.new('RGB',(W,H),a),g)
    d=ImageDraw.Draw(bg);light=tuple(min(255,c+20) for c in a);d.ellipse((W*.5-430,-190,W*.5+430,670),fill=light);bg=bg.filter(ImageFilter.GaussianBlur(110))
    n=len(names);cell=(W-100)//n
    for i,f in enumerate(names):
        im=Image.open(f'{R}/catalogue/card/{f}.webp').convert('RGB');box=ImageChops.invert(im.convert('L')).point(lambda v:255 if v>12 else 0).getbbox();im=im.crop(box)
        k=min((cell-40)/im.width,540/im.height);im=im.resize((round(im.width*k),round(im.height*k)),Image.LANCZOS)
        x=50+cell*i+(cell-im.width)//2;y=620-im.height
        sh=Image.new('L',(W,H),0);ImageDraw.Draw(sh).ellipse((x+im.width*.06,600,x+im.width*.94,640),fill=95);bg.paste((20,60,64),mask=sh.filter(ImageFilter.GaussianBlur(14)))
        layer=Image.new('RGB',(W,H),'white');layer.paste(im,(x,y));bg=ImageChops.multiply(bg,layer)
    # Our logo, faded, low in the corner so it never hides a scale.
    wm=Image.open(R+'/brand/watermark.png').convert('RGBA').getchannel('A');lw=230;wm=wm.resize((lw,round(wm.height*lw/wm.width)),Image.LANCZOS);x,y=W-lw-28,24
    sh=Image.new('L',(W,H),0);sh.paste(wm.point(lambda v:v*0.5),(x,y));bg.paste((15,35,40),mask=sh.filter(ImageFilter.GaussianBlur(4)));m=Image.new('L',(W,H),0);m.paste(wm.point(lambda v:v*0.75),(x,y));bg.paste((255,255,255),mask=m)
    bg.save(f'{R}/guides/{slug}.webp',quality=82,method=6)
