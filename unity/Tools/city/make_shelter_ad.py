"""The City Horse Market's poster in the bus shelters (B2477): the game's own horse in its bridle before an evening pasture, lettered
in Signika, lit from behind like a light box. It was white words on flat red. Writes the left half of
unity/Assets/CityLife/Resources/CityLife/shelter_ads.png; the right half, the bus route map, stays (--map lights that one from
behind too, to be used once).

The sky and the field are Poly Haven's "Grasslands Sunset" (CC0), 4k .hdr, from
https://dl.polyhaven.org/file/ph-assets/HDRIs/hdr/4k/grasslands_sunset_4k.hdr

    python3 -I unity/Tools/city/make_shelter_ad.py -- [--map] grasslands_sunset_4k.hdr      (Blender's bpy, numpy, Pillow)
"""
import bpy,math,sys,os,tempfile
from mathutils import Vector
sky,rot,coat,out,S=sys.argv[-1],120.0,'horse_coat_chestnut.jpg',os.path.join(tempfile.mkdtemp(),'horse.png'),160
R=os.path.normpath(os.path.dirname(os.path.abspath(__file__))+'/../../Assets')+'/'
T=R+'Ranch/Art/Textures/'
bpy.ops.wm.read_factory_settings(use_empty=True); sc=bpy.context.scene
bpy.ops.import_scene.fbx(filepath=R+'Ranch/Art/Models/PaintHorse.fbx')
arm=bpy.data.objects['PaintHorse']; act=bpy.data.actions['PaintHorse|PaintHorse|IdleLook']; arm.animation_data_create(); arm.animation_data.action=act
if hasattr(arm.animation_data,'action_slot') and act.slots: arm.animation_data.action_slot=act.slots[0]
sc.frame_set(int(act.frame_range[0])+2)
def mat(n,col,nor=None,cut=None,rough=.6,sheen=0):
    m=bpy.data.materials[n]; m.use_nodes=True; nt=m.node_tree; nt.nodes.clear(); b=nt.nodes.new('ShaderNodeBsdfPrincipled'); o=nt.nodes.new('ShaderNodeOutputMaterial'); nt.links.new(b.outputs[0],o.inputs[0])
    def im(f,nc=False):
        t=nt.nodes.new('ShaderNodeTexImage'); t.image=bpy.data.images.load(T+f); 
        if nc: t.image.colorspace_settings.name='Non-Color'
        return t
    nt.links.new(im(col).outputs[0],b.inputs['Base Color'])
    if nor: q=nt.nodes.new('ShaderNodeNormalMap'); nt.links.new(im(nor,True).outputs[0],q.inputs['Color']); nt.links.new(q.outputs[0],b.inputs['Normal'])
    if cut: t=im(cut,True); nt.links.new(t.outputs['Alpha'] if t.image.channels==4 else t.outputs[0],b.inputs['Alpha'])
    b.inputs['Roughness'].default_value=rough
mat('horse_coat',coat,'horse_coat_nor.jpg',rough=.56); mat('horse_hair','horse_hair_diff.jpg','horse_hair_nor.jpg','horse_hair_cut.png',.5); mat('horse_eye','horse_eye_diff.jpg',rough=.05); mat('horse_tack','horse_tack_diff.jpg','horse_tack_nor.jpg',rough=.45)
m_=bpy.data.materials['horse_hair'].node_tree; b_=next(n for n in m_.nodes if n.type=='BSDF_PRINCIPLED'); t_=b_.inputs['Base Color'].links[0].from_node; g_=m_.nodes.new('ShaderNodeMix'); g_.data_type='RGBA'; g_.blend_type='MULTIPLY'; g_.inputs[0].default_value=1; g_.inputs[7].default_value=(.34,.13,.055,1); m_.links.new(t_.outputs[0],g_.inputs[6]); m_.links.new(g_.outputs[2],b_.inputs['Base Color'])
bpy.data.objects['Object_115'].hide_render=True
dg=bpy.context.evaluated_depsgraph_get()
h=arm.matrix_world@arm.pose.bones['BN_Head_00_016_015'].head; n=arm.matrix_world@arm.pose.bones['BN_Neck_00_06_06'].head
f=Vector((h.x-n.x,h.y-n.y,0)).normalized(); s=Vector((f.y,-f.x,0))
w=bpy.data.worlds.new('w'); sc.world=w; w.use_nodes=True; N=w.node_tree; e=N.nodes.new('ShaderNodeTexEnvironment'); e.image=bpy.data.images.load(sky); N.links.new(e.outputs[0],N.nodes['Background'].inputs[0])
c=N.nodes.new('ShaderNodeTexCoord'); m=N.nodes.new('ShaderNodeMapping'); m.inputs['Rotation'].default_value[2]=math.radians(rot); N.links.new(c.outputs['Generated'],m.inputs[0]); N.links.new(m.outputs[0],e.inputs[0])
cam=bpy.data.objects.new('c',bpy.data.cameras.new('c')); sc.collection.objects.link(cam); sc.camera=cam
look=h.lerp(n,.42)+Vector((0,0,.30)); cam.location=look+(f*.62+s*.80).normalized()*4.2+Vector((0,0,-.45)); cam.rotation_euler=(look-cam.location).to_track_quat('-Z','Y').to_euler(); cam.data.sensor_fit='VERTICAL'; cam.data.angle=math.radians(27)
sc.render.engine='CYCLES'; sc.cycles.samples=S; sc.cycles.use_denoising=True; sc.render.resolution_x=512; sc.render.resolution_y=1024; sc.view_settings.view_transform='AgX'; sc.view_settings.look='AgX - Medium High Contrast' ; sc.view_settings.exposure=.25
sc.render.filepath=out; bpy.ops.render.render(write_still=True)


# ------------------------------------------------------------------ the words, and the light box
import numpy as np, glob
from PIL import Image,ImageDraw,ImageFont,ImageEnhance
FP=[f for f in glob.glob(R+'**/Signika*.ttf',recursive=True)][0]
def F(s,w=700):
    f=ImageFont.truetype(FP,s)
    try: f.set_variation_by_axes([w] if len(f.get_variation_axes())==1 else [w]+[a['default'] for a in f.get_variation_axes()][1:])
    except Exception: pass
    return f
im=Image.open(out).convert('RGB')
W,H=512,1024; S=4
# the sky deepens toward the top, so the white name stands out
a=np.asarray(im).astype(float)/255; y=np.linspace(0,1,H)[:,None,None]
k=np.clip(1-y/.42,0,1)**1.1; a=a*(1-k*.62)+np.array([.10,.19,.30])*k*.62
im=Image.fromarray((np.clip(a,0,1)*255).astype('uint8')).resize((W*S,H*S),Image.LANCZOS); d=ImageDraw.Draw(im)
def mid(t,cy,size,col,w=700,wide=None,space=0):
    f=F(size*S,w)
    L=sum(f.getlength(c) for c in t)+space*S*(len(t)-1); x=(W*S-L)/2
    for c in t: d.text((x,cy*S),c,font=f,fill=col,anchor='ls'); x+=f.getlength(c)+space*S
mid('CITY',122,70,(255,252,244),700,space=16); mid('HORSE',218,112,(255,252,244),700,space=3); mid('MARKET',304,90,(255,252,244),700,space=3)
red=(104,26,22); d.rectangle((0,866*S,W*S,H*S),fill=red); d.rectangle((0,866*S,W*S,871*S),fill=(226,196,132))
mid('Horses for every rider',932,43,(252,240,214),600); mid('Open daily',984,32,(232,206,150),500,space=1)
im=im.resize((W,H),Image.LANCZOS)
# lit from behind: a little brighter along the two tubes, darker at the frame
def lit(im):
    a=(np.asarray(im).astype(float)/255)**2.2; x=np.linspace(-1,1,im.size[0])[None,:,None]; y=np.linspace(-1,1,im.size[1])[:,None,None]
    g=(.80+.20*(np.exp(-((x-.42)/.34)**2)+np.exp(-((x+.42)/.34)**2)))*(1-.30*np.clip(np.abs(y)-.82,0,1)/.18)*(1-.25*np.clip(np.abs(x)-.88,0,1)/.12)
    return Image.fromarray((np.clip(a*g,0,1)**(1/2.2)*255+.5).astype('uint8'))
im=ImageEnhance.Contrast(ImageEnhance.Color(im).enhance(1.14)).enhance(1.10)
AD=R+'CityLife/Resources/CityLife/shelter_ads.png'
o=Image.open(AD).convert('RGB'); o.paste(lit(im),(0,0))
if '--map' in sys.argv: o.paste(lit(o.crop((512,0,1024,1024))),(512,0))     # only once: on the flat picture of B1164
o.save(AD)
