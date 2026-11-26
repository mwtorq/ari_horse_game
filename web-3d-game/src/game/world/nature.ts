import * as THREE from "three";
import { Textures } from "../materials.ts";
import type { WorldBuilder } from "./builders.ts";
import { CORE_HALF, L, REGIONS, WATER_LEVEL, WORLD_HALF, pondK } from "./layout.ts";
import { TERRAIN_SEGS, TERRAIN_SIZE, heightAt } from "./terrain.ts";

/** Shared wind uniform for grass/foliage sway */
export const windUniform = { value: 0 };

export type SkyRig = {
  update: (hour: number, focus: THREE.Vector3, season?: "spring" | "summer" | "fall" | "winter") => void;
  sun: THREE.DirectionalLight;
  hemi: THREE.HemisphereLight;
  daylight: () => number;
};

function lerpColor(stops: [number, number][], h: number, out: THREE.Color) {
  for (let i = 0; i < stops.length - 1; i++) {
    const [h0, c0] = stops[i]!;
    const [h1, c1] = stops[i + 1]!;
    if (h >= h0 && h <= h1) {
      const t = (h - h0) / (h1 - h0);
      return out.set(c0).lerp(new THREE.Color(c1), t);
    }
  }
  return out.set(stops[stops.length - 1]![1]);
}

const TOP: [number, number][] = [
  [0, 0x141a3e], [5, 0x2a2a5e], [6.5, 0x9a8ad0], [8, 0x7ab4ec], [16, 0x7ab4ec], [18.5, 0x9a7ac8], [20, 0x2e2258], [24, 0x141a3e],
];
const HORIZON: [number, number][] = [
  [0, 0x221e48], [5, 0x4a3a72], [6.3, 0xffb0b8], [7.5, 0xffdde8], [16.5, 0xffe2ec], [18.6, 0xffa0b0], [19.6, 0x7a4a86], [21, 0x262650], [24, 0x221e48],
];

export let currentSeason: "spring" | "summer" | "fall" | "winter" = "spring";

export function buildSky(scene: THREE.Scene, wb: WorldBuilder): SkyRig {
  const skyUniforms = {
    top: { value: new THREE.Color() },
    horizon: { value: new THREE.Color() },
    sunDir: { value: new THREE.Vector3(0, 1, 0) },
    sunColor: { value: new THREE.Color(0xfff2d8) },
    night: { value: 0 },
  };
  const skyMat = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    fog: false,
    uniforms: skyUniforms,
    vertexShader: `varying vec3 vDir; void main(){ vDir = normalize(position); vec4 p = modelViewMatrix * vec4(position,1.0); gl_Position = projectionMatrix * p; gl_Position.z = gl_Position.w; }`,
    fragmentShader: `
      uniform vec3 top, horizon, sunDir, sunColor; uniform float night; varying vec3 vDir;
      float hash(vec3 p){ p = fract(p*0.3183099+.1); p*=17.0; return fract(p.x*p.y*p.z*(p.x+p.y+p.z)); }
      void main(){
        float h = clamp(vDir.y, -0.2, 1.0);
        vec3 col = mix(horizon, top, pow(smoothstep(-0.02, 0.6, h), 0.7));
        float sd = max(dot(normalize(vDir), normalize(sunDir)), 0.0);
        col += sunColor * (pow(sd, 900.0) * 6.0 + pow(sd, 18.0) * 0.35 + pow(sd, 3.0) * 0.12) * (1.0 - night);
        // moon opposite the sun
        float md = max(dot(normalize(vDir), -normalize(sunDir)), 0.0);
        col += vec3(0.9,0.92,1.0) * pow(md, 1200.0) * 3.0 * night;
        // stars
        vec3 d = normalize(vDir) * 380.0;
        float s = hash(floor(d));
        float star = step(0.9965, s) * smoothstep(0.0, 0.25, h) * night;
        col += vec3(star);
        if (vDir.y < 0.0) col = mix(col, horizon * 0.85, smoothstep(0.0, -0.15, vDir.y));
        gl_FragColor = vec4(col, 1.0);
      }`,
  });
  const sky = new THREE.Mesh(new THREE.SphereGeometry(400, 48, 24), skyMat);
  sky.frustumCulled = false;
  sky.renderOrder = -1;
  scene.add(sky);

  // Clouds: soft clustered puffs that drift
  const cloudMat = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 1, transparent: true, opacity: 0.92, depthWrite: false });
  const clouds: THREE.Group[] = [];
  for (let i = 0; i < 26; i++) {
    const c = new THREE.Group();
    const n = 5 + Math.floor(Math.random() * 4);
    for (let j = 0; j < n; j++) {
      const p = new THREE.Mesh(new THREE.IcosahedronGeometry(2.4 + Math.random() * 2.2, 2), cloudMat);
      p.position.set(j * 2.6 - n * 1.3 + Math.random(), Math.random() * 1.4, (Math.random() - 0.5) * 3.5);
      p.scale.y = 0.62;
      c.add(p);
    }
    c.position.set((Math.random() - 0.5) * 360, 55 + Math.random() * 25, (Math.random() - 0.5) * 360);
    c.scale.setScalar(1.3 + Math.random() * 1.4);
    scene.add(c);
    clouds.push(c);
  }
  wb.updaters.push((_t, dt) => {
    for (const c of clouds) {
      c.position.x += dt * 1.6;
      if (c.position.x > 200) c.position.x = -200;
    }
  });

  const hemi = new THREE.HemisphereLight(0xffeaf6, 0x9ac888, 1.05);
  scene.add(hemi);
  const ambient = new THREE.AmbientLight(0xffe8f2, 0.42);
  scene.add(ambient);
  // soft fill from the opposite side — even Barbie-closet lighting
  const fill = new THREE.DirectionalLight(0xffd6ea, 0.55);
  fill.position.set(-40, 30, 25);
  scene.add(fill);
  const sun = new THREE.DirectionalLight(0xfff4e8, 1.95);
  sun.castShadow = true;
  sun.shadow.mapSize.set(1024, 1024);
  sun.shadow.radius = 3;
  const sc = sun.shadow.camera;
  sc.near = 1;
  sc.far = 160;
  sc.left = -38;
  sc.right = 38;
  sc.top = 38;
  sc.bottom = -38;
  sun.shadow.bias = -0.0004;
  sun.shadow.normalBias = 0.03;
  scene.add(sun);
  scene.add(sun.target);

  const fog = new THREE.Fog(0xffe8f0, 90, 450);
  scene.fog = fog;
  scene.background = null;

  let day = 1;
  const tmp = new THREE.Color();
  const update = (hour: number, focus: THREE.Vector3, season: "spring" | "summer" | "fall" | "winter" = "spring") => {
    currentSeason = season;
    // Sun arc: rises 6:00 east (+X), sets 18:30 west
    const t = (hour - 6) / 12.5;
    const ang = t * Math.PI;
    const elev = Math.sin(ang);
    const dir = new THREE.Vector3(Math.cos(ang), Math.max(elev, -0.3), -0.35).normalize();
    const nightDir = new THREE.Vector3(-Math.cos(ang), Math.abs(Math.sin(ang)) * 0.8 + 0.3, 0.25).normalize();
    day = THREE.MathUtils.smoothstep(elev, -0.08, 0.22);
    const lightDir = elev > -0.05 ? dir : nightDir;
    sun.position.copy(focus).addScaledVector(lightDir, 80);
    sun.target.position.copy(focus);
    sun.target.updateMatrixWorld();
    // snap shadow camera to texel grid to stop shimmering
    sun.intensity = 0.16 + day * 1.55;
    sun.color.set(day > 0.5 ? 0xfff2ea : 0xffc0b0).lerp(new THREE.Color(0xb8b0ff), 1 - day);
    hemi.intensity = 0.38 + day * 0.85;
    hemi.color.set(0xffeaf6).lerp(new THREE.Color(0x5a5a9a), 1 - day);
    hemi.groundColor.set(0x9ac888).lerp(new THREE.Color(0x1e2034), 1 - day);
    ambient.intensity = 0.22 + day * 0.28;
    fill.intensity = 0.2 + day * 0.4;
    scene.environmentIntensity = 0.18 + day * 0.4;
    lerpColor(TOP, hour, skyUniforms.top.value);
    lerpColor(HORIZON, hour, skyUniforms.horizon.value);
    skyUniforms.sunDir.value.copy(dir);
    skyUniforms.night.value = 1 - day;
    skyUniforms.sunColor.value.set(0xfff2d8).lerp(new THREE.Color(0xff9a60), 1 - THREE.MathUtils.smoothstep(elev, 0.0, 0.35));
    fog.color.copy(lerpColor(HORIZON, hour, tmp));
    // seasonal wash over the sky and fog
    const seasonTint =
      season === "summer" ? 0xfff6c8 :
      season === "fall" ? 0xffc090 :
      season === "winter" ? 0xd8e8f8 :
      0xffe0f0; // spring
    const seasonMix = season === "winter" ? 0.22 : season === "fall" ? 0.18 : season === "summer" ? 0.12 : 0.1;
    fog.color.lerp(new THREE.Color(seasonTint), seasonMix);
    skyUniforms.horizon.value.lerp(new THREE.Color(seasonTint), seasonMix * 0.7);
    if (season === "winter") {
      hemi.groundColor.lerp(new THREE.Color(0xc8d8e8), 0.35 * day);
      fog.near = 70;
      fog.far = 400;
    } else if (season === "fall") {
      hemi.groundColor.lerp(new THREE.Color(0xc49050), 0.25 * day);
      fog.near = 75;
      fog.far = 420;
    } else if (season === "summer") {
      hemi.groundColor.lerp(new THREE.Color(0x7aba48), 0.15 * day);
      fog.near = 90;
      fog.far = 480;
    } else {
      hemi.groundColor.lerp(new THREE.Color(0x9aca70), 0.12 * day);
      fog.near = 85;
      fog.far = 450;
    }
    cloudMat.color.set(0xffffff).lerp(new THREE.Color(0xffb8a0), (1 - THREE.MathUtils.smoothstep(elev, 0.05, 0.4)) * day).multiplyScalar(0.35 + day * 0.65);
    sky.position.copy(focus);
  };
  return { update, sun, hemi, daylight: () => day };
}

/** Terrain mesh sampled from heightAt with painted zones */
export function buildTerrain(wb: WorldBuilder) {
  const n = TERRAIN_SEGS;
  const geo = new THREE.PlaneGeometry(TERRAIN_SIZE, TERRAIN_SIZE, n, n);
  geo.rotateX(-Math.PI / 2);
  const pos = geo.attributes.position!;
  const colors = new Float32Array(pos.count * 3);
  const gA = new THREE.Color(0x6cbf5a);
  const gB = new THREE.Color(0x4fa04a);
  const gDry = new THREE.Color(0xa8c06a);
  const forest = new THREE.Color(0x3c7a3e);
  const dirt = new THREE.Color(0xc09a6a);
  const sand = new THREE.Color(0xf0dcae);
  const wetSand = new THREE.Color(0xc8b088);
  const rock = new THREE.Color(0x8a8680);
  const snow = new THREE.Color(0xf2f4f8);
  const woods = new THREE.Color(0x2f6634);
  const prairie = new THREE.Color(0xc8c070);
  const tmp = new THREE.Color();
  for (let i = 0; i < pos.count; i++) {
    const x = pos.getX(i);
    const z = pos.getZ(i);
    const h = heightAt(x, z);
    pos.setY(i, h);
    const nz = (Math.sin(x * 0.17) + Math.cos(z * 0.13) + Math.sin((x + z) * 0.05)) / 3 * 0.5 + 0.5;
    tmp.copy(gA).lerp(gB, nz);
    const core = Math.max(Math.abs(x), Math.abs(z)) < CORE_HALF + 20;
    if (core) {
      if (h > 1.6) tmp.lerp(gDry, Math.min(1, (h - 1.6) / 3));
      if (Math.hypot(x - L.forest.x, z - L.forest.z) < L.forest.r + 8) tmp.lerp(forest, 0.7);
      if (h > 4) tmp.lerp(rock, Math.min(1, (h - 4) / 3));
    } else {
      if (x < -200 && z > -290 && z < 30) tmp.lerp(woods, 0.55);
      if (x > 150 && x < 345 && z > 150) tmp.lerp(prairie, 0.45 + nz * 0.2);
      if (h > 14) tmp.lerp(gDry, Math.min(1, (h - 14) / 10) * 0.6);
      if (h > 24) tmp.lerp(rock, Math.min(1, (h - 24) / 10));
      if (h > 46) tmp.lerp(snow, Math.min(1, (h - 46) / 8));
      if (h < 0.6 && pondK(x, z) > 0) tmp.lerp(wetSand, 0.55);
    }
    // beach
    if (z > 98 && x < 0 && h < 2) {
      const k = THREE.MathUtils.smoothstep(z, 100, 108);
      tmp.lerp(sand, k);
      if (h < WATER_LEVEL + 0.25) tmp.lerp(wetSand, 0.6);
    }
    // barn yard dirt
    if (Math.abs(x) < 16 && z > -24 && z < 16) tmp.lerp(dirt, 0.45);
    colors[i * 3] = tmp.r;
    colors[i * 3 + 1] = tmp.g;
    colors[i * 3 + 2] = tmp.b;
  }
  geo.setAttribute("color", new THREE.BufferAttribute(colors, 3));
  geo.computeVertexNormals();
  const map = Textures.grass.clone();
  map.needsUpdate = true;
  map.repeat.set(TERRAIN_SIZE * 0.3, TERRAIN_SIZE * 0.3);
  const m = new THREE.Mesh(
    geo,
    new THREE.MeshStandardMaterial({ vertexColors: true, roughness: 0.92, metalness: 0, map, color: 0xffffff }),
  );
  m.receiveShadow = true;
  wb.group.add(m);

  wb.surface("sand", 2, (x, z) => z > 102 && x < 0 && heightAt(x, z) < 2);
  wb.surface("stone", 2, (x, z) => {
    const h = heightAt(x, z);
    return Math.max(Math.abs(x), Math.abs(z)) < CORE_HALF + 20 ? h > 4.5 || (x > 110 && x < 150 && z > 5 && z < 35) : h > 26;
  });
  wb.surface("water", 9, (x, z) => heightAt(x, z) < WATER_LEVEL - 0.1);
}

/** Animated water: ocean + creek */
export function buildWater(wb: WorldBuilder) {
  const uniforms = {
    time: { value: 0 },
    deep: { value: new THREE.Color(0x1d6f9a) },
    shallow: { value: new THREE.Color(0x5ec8d8) },
  };
  const mat = new THREE.MeshStandardMaterial({
    color: 0x3aa0c0,
    roughness: 0.08,
    metalness: 0.1,
    transparent: true,
    opacity: 0.82,
  });
  mat.onBeforeCompile = (sh) => {
    sh.uniforms.time = uniforms.time;
    sh.vertexShader = sh.vertexShader
      .replace("#include <common>", "#include <common>\nuniform float time; varying vec3 vWPos;")
      .replace(
        "#include <begin_vertex>",
        `#include <begin_vertex>
         vec4 wp0 = modelMatrix * vec4(position,1.0);
         float w = sin(wp0.x*0.35 + time*1.4)*0.06 + sin(wp0.z*0.5 - time*1.1)*0.05 + sin((wp0.x+wp0.z)*0.9+time*2.3)*0.02;
         transformed.z += w;
         vWPos = wp0.xyz;`,
      );
    sh.fragmentShader = sh.fragmentShader
      .replace("#include <common>", "#include <common>\nuniform float time; varying vec3 vWPos;")
      .replace(
        "#include <normal_fragment_maps>",
        `#include <normal_fragment_maps>
         vec3 nn = vec3(
           sin(vWPos.x*1.7+time*1.9)*0.08 + sin(vWPos.z*2.3 - time*1.3)*0.05,
           1.0,
           cos(vWPos.z*1.9+time*1.6)*0.08 + cos(vWPos.x*2.9 + time)*0.04);
         normal = normalize((viewMatrix * vec4(normalize(nn),0.0)).xyz);`,
      )
      .replace(
        "#include <color_fragment>",
        `#include <color_fragment>
         float foam = smoothstep(0.92, 1.0, sin(vWPos.z*0.8 - time*1.2 + sin(vWPos.x*0.2))*0.5+0.5);
         diffuseColor.rgb = mix(diffuseColor.rgb, vec3(1.0), foam*0.25);`,
      );
  };
  // One sheet at sea level: the ocean, creek, lake and river all show wherever the ground dips below it
  const water = new THREE.Mesh(new THREE.PlaneGeometry(WORLD_HALF * 2 + 400, WORLD_HALF * 2 + 400, 160, 160), mat);
  water.rotation.x = -Math.PI / 2;
  water.position.set(0, WATER_LEVEL, 0);
  wb.group.add(water);
  wb.updaters.push((t) => {
    uniforms.time.value = t;
  });
}

/** Wind-swayed instanced grass blades around the play areas */
export function buildGrass(wb: WorldBuilder, avoid: (x: number, z: number) => boolean) {
  const blade = new THREE.PlaneGeometry(0.09, 0.5, 1, 3);
  blade.translate(0, 0.25, 0);
  const posA = blade.attributes.position!;
  for (let i = 0; i < posA.count; i++) {
    const y = posA.getY(i);
    posA.setX(i, posA.getX(i) * (1 - y * 1.6));
  }
  const mat = new THREE.MeshStandardMaterial({ color: 0x6ec85a, roughness: 0.85, side: THREE.DoubleSide });
  mat.onBeforeCompile = (sh) => {
    sh.uniforms.wind = windUniform;
    sh.vertexShader = sh.vertexShader
      .replace("#include <common>", "#include <common>\nuniform float wind;")
      .replace(
        "#include <begin_vertex>",
        `#include <begin_vertex>
         #ifdef USE_INSTANCING
         vec4 ip = instanceMatrix * vec4(0.0,0.0,0.0,1.0);
         float sway = sin(wind*1.6 + ip.x*0.35 + ip.z*0.27) * 0.18 + sin(wind*3.1 + ip.x) * 0.05;
         transformed.x += sway * position.y * position.y * 3.0;
         transformed.z += sway * 0.5 * position.y * position.y * 3.0;
         #endif`,
      );
  };
  const count = 12000;
  const mesh = new THREE.InstancedMesh(blade, mat, count);
  const dummy = new THREE.Object3D();
  const color = new THREE.Color();
  let n = 0;
  for (let tries = 0; tries < count * 3 && n < count; tries++) {
    const x = (Math.random() - 0.5) * 230;
    const z = (Math.random() - 0.5) * 230;
    if (avoid(x, z)) continue;
    const h = heightAt(x, z);
    if (h < WATER_LEVEL + 0.15) continue;
    dummy.position.set(x, h - 0.02, z);
    dummy.rotation.set(0, Math.random() * Math.PI, (Math.random() - 0.5) * 0.3);
    const s = 0.6 + Math.random() * 0.9;
    dummy.scale.set(s, s * (0.8 + Math.random() * 0.6), s);
    dummy.updateMatrix();
    mesh.setMatrixAt(n, dummy.matrix);
    color.setHSL(0.27 + Math.random() * 0.06, 0.55, 0.36 + Math.random() * 0.16);
    mesh.setColorAt(n, color);
    n++;
  }
  mesh.count = n;
  mesh.receiveShadow = true;
  wb.group.add(mesh);

  // Wildflowers
  const fGeo = new THREE.IcosahedronGeometry(0.07, 0);
  const fMat = new THREE.MeshStandardMaterial({ roughness: 0.6 });
  const fl = new THREE.InstancedMesh(fGeo, fMat, 900);
  const fc = [0xffe066, 0xff8ab8, 0xffffff, 0xc09aff, 0xff7060];
  let f = 0;
  for (let tries = 0; tries < 3000 && f < 900; tries++) {
    const x = (Math.random() - 0.5) * 230;
    const z = (Math.random() - 0.5) * 230;
    if (avoid(x, z)) continue;
    const h = heightAt(x, z);
    if (h < WATER_LEVEL + 0.2) continue;
    dummy.position.set(x, h + 0.28 + Math.random() * 0.12, z);
    dummy.scale.setScalar(0.8 + Math.random() * 0.8);
    dummy.updateMatrix();
    fl.setMatrixAt(f, dummy.matrix);
    fl.setColorAt(f, color.set(fc[f % fc.length]!));
    f++;
  }
  fl.count = f;
  wb.group.add(fl);
}

/** Tile size for instanced scatter — each tile is its own mesh so off-screen tiles are culled */
const SCATTER_TILE = 96;
function byTile<T extends { x: number; z: number }>(spots: T[]): T[][] {
  const tiles = new Map<string, T[]>();
  for (const s of spots) {
    const k = `${Math.floor(s.x / SCATTER_TILE)},${Math.floor(s.z / SCATTER_TILE)}`;
    let t = tiles.get(k);
    if (!t) tiles.set(k, (t = []));
    t.push(s);
  }
  return [...tiles.values()];
}

function lumpyCrown(detail: number) {
  const g = new THREE.IcosahedronGeometry(1.5, detail);
  const p = g.attributes.position!;
  for (let i = 0; i < p.count; i++) {
    const v = new THREE.Vector3(p.getX(i), p.getY(i), p.getZ(i));
    const k = 1 + Math.sin(v.x * 3.1) * 0.08 + Math.cos(v.y * 2.7 + v.z) * 0.08;
    v.multiplyScalar(k);
    p.setXYZ(i, v.x, v.y, v.z);
  }
  g.computeVertexNormals();
  return g;
}

/** Instanced trees: rounded deciduous + layered pines, each with a trunk collider */
export function buildTrees(
  wb: WorldBuilder,
  spots: { x: number; z: number; pine: boolean; s: number }[],
) {
  const trunkGeo = new THREE.CylinderGeometry(0.16, 0.26, 2.2, 7);
  trunkGeo.translate(0, 1.1, 0);
  const crownNear = lumpyCrown(2);
  const crownFar = lumpyCrown(1);
  const pineNear = new THREE.ConeGeometry(1.4, 2.0, 9);
  const pineFar = new THREE.ConeGeometry(1.4, 2.0, 6);
  const trunkMat = new THREE.MeshStandardMaterial({ color: 0x6a4a32, roughness: 0.95, map: Textures.wood });
  const leafMat = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.8 });
  leafMat.onBeforeCompile = (sh) => {
    sh.uniforms.wind = windUniform;
    sh.vertexShader = sh.vertexShader
      .replace("#include <common>", "#include <common>\nuniform float wind;")
      .replace(
        "#include <begin_vertex>",
        `#include <begin_vertex>
         #ifdef USE_INSTANCING
         vec4 ip = instanceMatrix * vec4(0.0,0.0,0.0,1.0);
         transformed.x += sin(wind*0.9 + ip.x*0.2) * 0.05 * (position.y + 1.5);
         #endif`,
      );
  };
  const d = new THREE.Object3D();
  const c = new THREE.Color();
  for (const tile of byTile(spots)) {
    const far = Math.max(Math.abs(tile[0]!.x), Math.abs(tile[0]!.z)) > CORE_HALF + 20;
    const decid = tile.filter((s) => !s.pine);
    const pines = tile.filter((s) => s.pine);
    const trunks = new THREE.InstancedMesh(trunkGeo, trunkMat, tile.length);
    const crowns = new THREE.InstancedMesh(far ? crownFar : crownNear, leafMat, Math.max(1, decid.length * 3));
    const pineLayers = new THREE.InstancedMesh(far ? pineFar : pineNear, leafMat, Math.max(1, pines.length * 4));
    let ti = 0;
    let ci = 0;
    let pi = 0;
    for (const s of tile) {
      const y = heightAt(s.x, s.z);
      d.position.set(s.x, y - 0.1, s.z);
      d.rotation.set(0, Math.random() * Math.PI * 2, 0);
      d.scale.setScalar(s.s);
      d.updateMatrix();
      trunks.setMatrixAt(ti++, d.matrix);
      d.rotation.set(0, 0, 0);
      if (s.pine) {
        for (let k = 0; k < 4; k++) {
          d.position.set(s.x, y + (1.9 + k * 0.95) * s.s, s.z);
          d.scale.set(s.s * (1.25 - k * 0.22), s.s * 1.05, s.s * (1.25 - k * 0.22));
          d.updateMatrix();
          pineLayers.setMatrixAt(pi, d.matrix);
          const pineHue = currentSeason === "winter" ? 0.38 : currentSeason === "fall" ? 0.28 : 0.36;
          pineLayers.setColorAt(pi++, c.setHSL(pineHue + Math.random() * 0.03, currentSeason === "winter" ? 0.25 : 0.5, 0.27 + k * 0.025));
        }
      } else {
        const offs = [[0, 3.0, 0, 1.0], [0.8, 2.6, 0.4, 0.72], [-0.7, 2.7, -0.4, 0.75]];
        for (const [ox, oy, oz, sc] of offs) {
          d.position.set(s.x + ox! * s.s, y + oy! * s.s, s.z + oz! * s.s);
          d.scale.set(s.s * sc! * 1.15, s.s * sc! * 0.95, s.s * sc! * 1.15);
          d.updateMatrix();
          crowns.setMatrixAt(ci, d.matrix);
          const hue = currentSeason === "fall" ? 0.08 + Math.random() * 0.08 : currentSeason === "winter" ? 0.55 + Math.random() * 0.05 : currentSeason === "summer" ? 0.28 + Math.random() * 0.04 : 0.30 + Math.random() * 0.06;
          const sat = currentSeason === "winter" ? 0.15 : currentSeason === "fall" ? 0.7 : 0.58;
          const lit = currentSeason === "winter" ? 0.72 : currentSeason === "fall" ? 0.45 : 0.38 + Math.random() * 0.1;
          crowns.setColorAt(ci++, c.setHSL(hue, sat, lit));
        }
      }
      wb.collider(s.x, y + 1.2, s.z, 0.32 * s.s, 1.2, 0.32 * s.s);
    }
    crowns.count = ci;
    pineLayers.count = pi;
    for (const m of [trunks, crowns, pineLayers]) {
      if (!m.count) continue;
      m.computeBoundingSphere();
      m.castShadow = true;
      m.receiveShadow = !far;
      wb.group.add(m);
    }
  }
}

/** Rocks scattered as accents */
export function buildRocks(wb: WorldBuilder, spots: { x: number; z: number; s: number }[]) {
  const geo = new THREE.DodecahedronGeometry(1, 1);
  const p = geo.attributes.position!;
  for (let i = 0; i < p.count; i++) {
    const k = 0.85 + Math.sin(p.getX(i) * 5 + p.getZ(i) * 3) * 0.12;
    p.setXYZ(i, p.getX(i) * k, p.getY(i) * k * 0.7, p.getZ(i) * k);
  }
  geo.computeVertexNormals();
  const mat = new THREE.MeshStandardMaterial({ color: 0x9a948c, roughness: 0.95, map: Textures.stone });
  const d = new THREE.Object3D();
  for (const tile of byTile(spots)) {
    const mesh = new THREE.InstancedMesh(geo, mat, tile.length);
    tile.forEach((s, i) => {
      d.position.set(s.x, heightAt(s.x, s.z) + s.s * 0.2, s.z);
      d.rotation.set(Math.random(), Math.random() * 6, Math.random() * 0.3);
      d.scale.setScalar(s.s);
      d.updateMatrix();
      mesh.setMatrixAt(i, d.matrix);
      if (s.s > 0.6) wb.collider(s.x, heightAt(s.x, s.z) + s.s * 0.4, s.z, s.s * 0.8, s.s * 0.5, s.s * 0.8);
    });
    mesh.computeBoundingSphere();
    mesh.castShadow = true;
    mesh.receiveShadow = true;
    wb.group.add(mesh);
  }
}

/** Locked region gates: barrier fence + sign. Returns removers keyed by region. */
export function buildGates(wb: WorldBuilder): Map<string, THREE.Group> {
  const out = new Map<string, THREE.Group>();
  for (const r of REGIONS) {
    const grp = new THREE.Group();
    wb.group.add(grp);
    wb.fence(r.gate.ax, r.gate.az, r.gate.bx, r.gate.bz, { color: 0xd86a7a, tag: `gate_${r.id}`, height: 1.5, parent: grp });
    const mx = (r.gate.ax + r.gate.bx) / 2;
    const mz = (r.gate.az + r.gate.bz) / 2;
    const dx = r.gate.bx - r.gate.ax;
    const dz = r.gate.bz - r.gate.az;
    const len = Math.hypot(dx, dz);
    let nx = -dz / len;
    let nz = dx / len;
    if (nx * -mx + nz * -mz < 0) {
      nx = -nx;
      nz = -nz;
    }
    // face the sign toward the approaching player (ranch side)
    const sign = wb.signBoard(`${r.name} — closed`, mx + nx * 1.4, mz + nz * 1.4, Math.atan2(nx, nz), r.requirement);
    wb.group.remove(sign);
    grp.add(sign);
    wb.colliders[wb.colliders.length - 1]!.tag = `gate_${r.id}`;
    out.set(r.id, grp);
  }
  return out;
}
