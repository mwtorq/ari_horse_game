"""Renders the three pictures that shop_goods._still_life paints over for the shops' framed prints (B2569): a show ribbon, bread, flowers.

They are still lifes of our own garden flowers and the CC0 goods scans the shops already use, lit from a window on the left.
Run from unity/:  python3.11 Tools/world/make_still_lifes.py ribbon|bread|flowers <folder of goods scans> out.jpg
The committed ones are art_sources/20_ribbon.jpg, 21_bread.jpg and 22_flowers.jpg (512 px).
"""
import math
import os
import random
import sys

import bpy
from mathutils import Vector, Matrix
U = os.getcwd() + '/'
which, PH, out = sys.argv[1], sys.argv[2].rstrip('/') + '/', os.path.abspath(sys.argv[3])
bpy.ops.wm.read_factory_settings(use_empty=True)
S=bpy.context.scene
def mat(n,col,rough=0.6,img=None,scale=1.0,sheen=0):
    m=bpy.data.materials.new(n); m.use_nodes=True; b=m.node_tree.nodes['Principled BSDF']; b.inputs['Base Color'].default_value=(*col,1); b.inputs['Roughness'].default_value=rough
    if sheen and 'Sheen Weight' in b.inputs: b.inputs['Sheen Weight'].default_value=sheen
    if img:
        t=m.node_tree.nodes.new('ShaderNodeTexImage'); t.image=bpy.data.images.load(img); mp=m.node_tree.nodes.new('ShaderNodeMapping'); tc=m.node_tree.nodes.new('ShaderNodeTexCoord')
        mp.inputs['Scale'].default_value=(scale,scale,scale); m.node_tree.links.new(tc.outputs['Generated'],mp.inputs[0]); m.node_tree.links.new(mp.outputs[0],t.inputs[0]); m.node_tree.links.new(t.outputs[0],b.inputs['Base Color'])
    return m
def put(path,loc,h=None,w=None,rz=0,rx=0,ry=0,tex=None,cut=0):
    old=set(bpy.data.objects)
    if path.endswith('.fbx'): bpy.ops.import_scene.fbx(filepath=path)
    else: bpy.ops.import_scene.gltf(filepath=path)
    new=[o for o in bpy.data.objects if o not in old]; bpy.context.view_layer.update()
    ms=[o for o in new if o.type=='MESH']
    pts=[o.matrix_world@v.co for o in ms for v in o.data.vertices]
    lo=Vector([min(p[i] for p in pts) for i in range(3)]); hi=Vector([max(p[i] for p in pts) for i in range(3)]); c=Vector(((lo.x+hi.x)/2,(lo.y+hi.y)/2,lo.z))
    s=(h/(hi.z-lo.z)) if h else (w/max(hi.x-lo.x,hi.y-lo.y)) if w else 1
    M=Matrix.Translation(loc)@Matrix.Rotation(rz,4,'Z')@Matrix.Rotation(rx,4,'X')@Matrix.Rotation(ry,4,'Y')@Matrix.Scale(s,4)@Matrix.Translation(-c)
    for o in ms:
        for m in o.data.materials:
            if not m or not m.use_nodes: continue
            b=next((n for n in m.node_tree.nodes if n.type=='BSDF_PRINCIPLED'),None)
            if not b: continue
            for k,v in (('Metallic',0.0),('Roughness',0.5)):
                for l in list(b.inputs[k].links): m.node_tree.links.remove(l)
                b.inputs[k].default_value=v
            if tex:
                for l in list(b.inputs['Base Color'].links): m.node_tree.links.remove(l)
                t=m.node_tree.nodes.new('ShaderNodeTexImage'); t.image=bpy.data.images.load(tex); m.node_tree.links.new(t.outputs[0],b.inputs['Base Color']); m.node_tree.links.new(t.outputs[1],b.inputs['Alpha'])
    if cut:
        import bmesh
        for o in ms:
            bm=bmesh.new(); bm.from_mesh(o.data); mw=o.matrix_world
            R=max(hi.x-lo.x,hi.y-lo.y)/2
            rad=lambda q:((q.x-c.x)**2+(q.y-c.y)**2)**.5
            dead=[f for f in bm.faces if (lambda q:rad(q)>.5*R or ((q.z-lo.z)<cut*(hi.z-lo.z) and rad(q)>0.12*R))(mw@f.calc_center_median())]
            bmesh.ops.delete(bm,geom=dead,context='FACES'); bm.to_mesh(o.data); bm.free()
    wm={o:o.matrix_world.copy() for o in ms}
    for o in ms:
        o.parent=None; o.matrix_world=M@wm[o]
    return ms,(hi-lo)*s
ph=lambda n:f'{PH}{n}/{n}.gltf'
def plane(loc,sx,sy,rx,m):
    bpy.ops.mesh.primitive_plane_add(size=1,location=loc,rotation=(rx,0,0)); o=bpy.context.object; o.scale=(sx,sy,1); o.data.materials.append(m); return o
cam=bpy.data.objects.new('c',bpy.data.cameras.new('c')); S.collection.objects.link(cam); S.camera=cam
def look(p,t,lens): cam.location=p; cam.rotation_euler=(Vector(t)-Vector(p)).to_track_quat('-Z','Y').to_euler(); cam.data.lens=lens
def area(p,t,e,size,col=(1,1,1)):
    l=bpy.data.lights.new('a','AREA'); l.energy=e; l.size=size; l.color=col; o=bpy.data.objects.new('a',l); S.collection.objects.link(o); o.location=p; o.rotation_euler=(Vector(t)-Vector(p)).to_track_quat('-Z','Y').to_euler()
w=bpy.data.worlds.new('w'); S.world=w; w.use_nodes=True; w.node_tree.nodes['Background'].inputs[0].default_value=(0.5,0.48,0.44,1); w.node_tree.nodes['Background'].inputs[1].default_value=0.14
wood=U+'Assets/World/Art/Textures/Town/town_wood_diff.jpg'
if which=='bread':
    plane((0,0.1,0),1.6,0.9,0,mat('t',(.3,.18,.1),.55,wood,1.5)); plane((0,0.6,0.5),3,1.6,math.pi/2,mat('b',(.10,.075,.05),.9))
    put(ph('hamburger_buns'),(-0.10,-0.02,0.0),w=0.30,rz=.3); put(ph('croissant'),(0.10,-0.10,0.0),w=0.19,rz=.5); put(ph('croissant'),(0.0,-0.14,0.0),w=0.18,rz=2.4)
    put(ph('jug_01'),(0.17,0.12,0.0),h=0.26,rz=2.2)
    put(ph('wicker_basket_02'),(-0.02,0.2,0.0),w=0.3,rz=.2)
    for i,(x,y) in enumerate(((-.06,.17),(.02,.16),(-.02,.22),(.05,.22))): put(ph('food_apple_01'),(x,y,0.1+0.02*(i%2)),w=0.085,rz=i)
    put(ph('food_pears_asian_01'),(0.21,-0.06,0),w=0.11,rz=1)
    look((0.05,-0.95,0.36),(0.035,0.05,0.10),66); area((-0.9,-0.5,0.9),(0,0,0.1),16,0.5,(1,.93,.82))
elif which=='flowers':
    plane((0,0.1,0),1.6,0.9,0,mat('t',(.3,.2,.12),.55,wood,1.5)); plane((0,0.6,0.5),3,1.8,math.pi/2,mat('b',(.085,.095,.08),.9))
    put(ph('ceramic_vase_01'),(0,0,0),h=0.24)
    rnd=random.Random(5); C=U+'Assets/Backlog/Resources/Crops/'
    n=0
    for k,(f,cnt,h) in enumerate((('rose',4,.34),('daisy',5,.30),('tulip',5,.36),('poppy',4,.34))):
        for i in range(cnt):
            a=rnd.uniform(0,6.283); t=rnd.uniform(.05,.5); put(C+f+'.fbx',(0.02*math.cos(a),0.02*math.sin(a),0.14),h=h*.72*rnd.uniform(.72,1.12),rz=rnd.uniform(0,6),rx=t*math.sin(a),ry=t*math.cos(a),tex=U+'Assets/Ranch/Art/Textures/garden_plants_atlas.png',cut=.6); n+=1
    look((0,-1.25,0.40),(0,0,0.235),78); area((-0.9,-0.7,1.0),(0,0,0.25),22,0.5,(1,.95,.88))
else:
    plane((0,0.05,0),2,2,math.pi/2,mat('b',(.16,.10,.06),.7,wood,1.2))
    sat=lambda n,c: mat(n,c,.35,sheen=.4)
    B,Wt,G=sat('blue',(.035,.10,.33)),sat('cream',(.72,.68,.58)),mat('gold',(.55,.38,.12),.35)
    def pleat(r0,r1,y,m,n=44,z0=0.06):
        vs=[];fs=[];k=n*6
        for i in range(k):
            a=2*math.pi*i/k; f=math.cos(a*n); g=math.cos(a*n+1.1)
            for r,d in ((r0,0.0),((r0+r1)/2,0.007*f),(r1*(1+.01*g),0.012*f)): vs.append((r*math.cos(a),y-0.006-d,z0+r*math.sin(a)))
        for i in range(k):
            j=(i+1)%k
            for q in range(2): fs.append((i*3+q,i*3+q+1,j*3+q+1,j*3+q))
        me=bpy.data.meshes.new('p'); me.from_pydata(vs,[],fs); [setattr(p,'use_smooth',True) for p in me.polygons]; o=bpy.data.objects.new('p',me); S.collection.objects.link(o); me.materials.append(m)
    pleat(.05,.125,0.0,B); pleat(.045,.098,-.016,Wt,40); pleat(.03,.074,-.032,B,34)
    bpy.ops.mesh.primitive_cylinder_add(radius=.042,depth=.012,location=(0,-.05,.06),rotation=(math.pi/2,0,0),vertices=64); bpy.context.object.data.materials.append(G)
    bpy.ops.mesh.primitive_torus_add(major_radius=.042,minor_radius=.004,location=(0,-.056,.06),rotation=(math.pi/2,0,0)); bpy.context.object.data.materials.append(G)
    _,d=put(ph('horse_statue_01'),(0,-.06,.032),h=.05,rz=0)
    for sx,m,L,y in ((-1,B,.27,.0),(1,B,.25,.0),(0,Wt,.28,-.022)):
        vs=[];fs=[];N=24
        for i in range(N+1):
            t=i/N; cx=sx*(.018+.045*t); wv=.008*math.sin(t*7+sx); hw=.024
            zz=.0-L*t
            vs+= [(cx-hw,y-.004-wv,zz),(cx,y-.006-wv,zz+(0.02 if i==N else 0)),(cx+hw,y-.004-wv,zz)]
        for i in range(N): fs+= [(i*3,i*3+1,i*3+4,i*3+3),(i*3+1,i*3+2,i*3+5,i*3+4)]
        me=bpy.data.meshes.new('r'); me.from_pydata(vs,[],fs); [setattr(p,'use_smooth',True) for p in me.polygons]; o=bpy.data.objects.new('r',me); S.collection.objects.link(o); me.materials.append(m)
    look((0,-1.2,-.03),(0,0,-.045),85); area((-0.8,-0.8,0.7),(0,0,0),14,0.35,(1,.95,.88))
S.render.engine='CYCLES'; S.cycles.samples=32; S.cycles.use_denoising=False; S.render.resolution_x=S.render.resolution_y=512; S.view_settings.view_transform='AgX' ; S.view_settings.exposure=0.6
S.render.image_settings.file_format='JPEG'; S.render.image_settings.quality=92; S.render.filepath=out; bpy.ops.render.render(write_still=True)
