import * as THREE from "three";
import { mergeGeometries, mergeVertices } from "three/examples/jsm/utils/BufferGeometryUtils.js";
import { Textures } from "../materials.ts";
import { beveledBoxGeo, softRailGeo, taperedPostGeo, type WorldBuilder } from "./builders.ts";
import { CORE_HALF, L, REGIONS, WATER_LEVEL, WORLD_HALF, beachEdgeK, inBusyCity, pondK, underwaterCliffK, underwaterK } from "./layout.ts";
import { TERRAIN_SEGS, TERRAIN_SIZE, heightAt } from "./terrain.ts";

/** Shared wind uniform for grass/foliage sway */
export const windUniform = { value: 0 };
/** 0.22 mowed short … 1.0 full meadow — driven by PlayerState.lawnHeight */
export const grassHeightUniform = { value: 1 };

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

/** Ranch-sky: dusty teal dome + cream horizons (reads different from prior blue day) */
const TOP: [number, number][] = [
  [0, 0x12183a], [5, 0x24305a], [6.5, 0x7ab0c0], [8, 0x6eb8c8], [12, 0x5aa8b8], [16, 0x6eb8c8], [18.5, 0x8a90c0], [20, 0x242850], [24, 0x12183a],
];
const HORIZON: [number, number][] = [
  [0, 0x1c2040], [5, 0x3a4068], [6.3, 0xffd0a8], [7.5, 0xffecd8], [12, 0xf0e6d0], [16.5, 0xffe0c4], [18.6, 0xffb088], [19.6, 0x5a5878], [21, 0x222848], [24, 0x1c2040],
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
        col += sunColor * (pow(sd, 900.0) * 6.0 + pow(sd, 60.0) * 0.28 + pow(sd, 18.0) * 0.32 + pow(sd, 5.0) * 0.1 + pow(sd, 2.0) * 0.05) * (1.0 - night);
        // gentle atmospheric haze hugging the horizon
        col = mix(col, horizon, (1.0 - smoothstep(0.0, 0.28, h)) * 0.22 * (1.0 - night));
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
  const sky = new THREE.Mesh(new THREE.SphereGeometry(400, 96, 48), skyMat);
  sky.frustumCulled = false;
  sky.renderOrder = -1;
  scene.add(sky);

  // Clouds: soft clustered puffs merged per cloud (few draw calls, many puff segments)
  const cloudMat = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 1, transparent: true, opacity: 0.9, depthWrite: false });
  const puffGeos = [0, 1, 2].map((i) => new THREE.SphereGeometry(1, 28 + i * 2, 20 + i * 2));
  const clouds: THREE.Mesh[] = [];
  const pd = new THREE.Object3D();
  for (let i = 0; i < 26; i++) {
    const parts: THREE.BufferGeometry[] = [];
    const n = 8 + Math.floor(Math.random() * 6);
    for (let j = 0; j < n; j++) {
      const g = puffGeos[j % puffGeos.length]!.clone();
      const along = j / (n - 1) - 0.5;
      const r = (2.2 + Math.random() * 2.2) * (1 - Math.abs(along) * 0.7);
      pd.position.set(along * n * 2.1 + (Math.random() - 0.5) * 1.2, Math.random() * 1.5 + (1 - Math.abs(along) * 2) * 0.8, (Math.random() - 0.5) * 3.6);
      pd.scale.set(r * 1.1, r * 0.6, r);
      pd.updateMatrix();
      g.applyMatrix4(pd.matrix);
      parts.push(g);
    }
    const merged = mergeGeometries(parts)!;
    for (const g of parts) g.dispose();
    const c = new THREE.Mesh(merged, cloudMat);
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

  // Warm ranch daylight — cream sky bounce + ochre meadow ground (not lime)
  const hemi = new THREE.HemisphereLight(0xfff0e0, 0xb8a868, 1.2);
  scene.add(hemi);
  const ambient = new THREE.AmbientLight(0xfff6ea, 0.42);
  scene.add(ambient);
  const fill = new THREE.DirectionalLight(0xd8e8f8, 0.48);
  fill.position.set(-40, 30, 25);
  scene.add(fill);
  const sun = new THREE.DirectionalLight(0xfff4e4, 1.85);
  sun.castShadow = true;
  const nav = typeof navigator !== "undefined" ? (navigator as Navigator & { deviceMemory?: number }) : undefined;
  const lowEndHost = (nav?.deviceMemory ?? 4) <= 2;
  const shadowRes = lowEndHost ? 2048 : 4096;
  sun.shadow.mapSize.set(shadowRes, shadowRes);
  sun.shadow.radius = 6;
  sun.shadow.blurSamples = 16;
  const sc = sun.shadow.camera;
  sc.near = 1;
  sc.far = 160;
  sc.left = -40;
  sc.right = 40;
  sc.top = 40;
  sc.bottom = -40;
  sun.shadow.bias = -0.00035;
  sun.shadow.normalBias = 0.035;
  scene.add(sun);
  scene.add(sun.target);

  const fog = new THREE.Fog(0xe8eef4, 180, 1600);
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
    sun.intensity = 0.14 + day * 1.48;
    sun.color.set(day > 0.5 ? 0xfff2e0 : 0xffb898).lerp(new THREE.Color(0x8890c0), 1 - day);
    hemi.intensity = 0.4 + day * 0.86;
    hemi.color.set(0xe8f2ff).lerp(new THREE.Color(0x4a5288), 1 - day);
    hemi.groundColor.set(0xb8a868).lerp(new THREE.Color(0x1a2030), 1 - day);
    ambient.intensity = 0.22 + day * 0.28;
    fill.intensity = 0.18 + day * 0.36;
    scene.environmentIntensity = 0.2 + day * 0.42;
    lerpColor(TOP, hour, skyUniforms.top.value);
    lerpColor(HORIZON, hour, skyUniforms.horizon.value);
    skyUniforms.sunDir.value.copy(dir);
    skyUniforms.night.value = 1 - day;
    skyUniforms.sunColor.value.set(0xfff4d8).lerp(new THREE.Color(0xff9860), 1 - THREE.MathUtils.smoothstep(elev, 0.0, 0.35));
    fog.color.copy(lerpColor(HORIZON, hour, tmp));
    // seasonal wash — greens / golds / cool blue, never pink
    const seasonTint =
      season === "summer" ? 0xfff6c8 :
      season === "fall" ? 0xffc090 :
      season === "winter" ? 0xd8e8f4 :
      0xe8f4dc; // spring meadow
    const seasonMix = season === "winter" ? 0.2 : season === "fall" ? 0.16 : season === "summer" ? 0.1 : 0.08;
    fog.color.lerp(new THREE.Color(seasonTint), seasonMix);
    skyUniforms.horizon.value.lerp(new THREE.Color(seasonTint), seasonMix * 0.65);
    if (season === "winter") {
      hemi.groundColor.lerp(new THREE.Color(0xc8d8e8), 0.35 * day);
      fog.near = 140;
      fog.far = 1200;
    } else if (season === "fall") {
      hemi.groundColor.lerp(new THREE.Color(0xc49050), 0.22 * day);
      fog.near = 160;
      fog.far = 1500;
    } else if (season === "summer") {
      hemi.groundColor.lerp(new THREE.Color(0x9aba58), 0.14 * day);
      fog.near = 200;
      fog.far = 1800;
    } else {
      hemi.groundColor.lerp(new THREE.Color(0xa8b868), 0.12 * day);
      fog.near = 180;
      fog.far = 1600;
    }
    cloudMat.color.set(0xffffff).lerp(new THREE.Color(0xffc8a0), (1 - THREE.MathUtils.smoothstep(elev, 0.05, 0.4)) * day).multiplyScalar(0.35 + day * 0.65);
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
  // Painterly ranch meadow — ochre / sage / cream (never flat lime Minecraft green)
  const gA = new THREE.Color(0x9aaa58);
  const gB = new THREE.Color(0x7a9450);
  const gDry = new THREE.Color(0xd0bc78);
  const gGold = new THREE.Color(0xd8b858);
  const gSage = new THREE.Color(0x6a8860);
  const gCream = new THREE.Color(0xc8c890);
  /** Normal pine forest floor — bright olive (clearly lighter than dark forest) */
  const forest = new THREE.Color(0x5a9058);
  /** Dark forest floor — near-black green (unmistakable vs normal) */
  const woods = new THREE.Color(0x1a3020);
  /** Mid-spoke meadow — soft emerald like the overview (matte, not pond-green) */
  const meadowRich = new THREE.Color(0x6a9458);
  const dirt = new THREE.Color(0xc4a070);
  const dirtSoft = new THREE.Color(0xb89868);
  const sand = new THREE.Color(0xf0c878);
  const sandDeep = new THREE.Color(0xd4a050);
  const wetSand = new THREE.Color(0xc8b090);
  const rock = new THREE.Color(0x96928c);
  const snow = new THREE.Color(0xf2f6fa);
  const ice = new THREE.Color(0xd8e8f4);
  const prairie = new THREE.Color(0xd8c878);
  const reef = new THREE.Color(0x6a9888);
  const cityStone = new THREE.Color(0xa89888);
  const tmp = new THREE.Color();
  for (let i = 0; i < pos.count; i++) {
    const x = pos.getX(i);
    const z = pos.getZ(i);
    const h = heightAt(x, z);
    pos.setY(i, h);
    const nz = (Math.sin(x * 0.17) + Math.cos(z * 0.13) + Math.sin((x + z) * 0.05)) / 3 * 0.5 + 0.5;
    tmp.copy(gA).lerp(gB, nz);
    const fine = Math.sin(x * 0.61 + Math.cos(z * 0.47) * 1.7) * Math.cos(z * 0.53 - x * 0.19) * 0.5 + 0.5;
    const patch = Math.sin(x * 0.029 + 1.3) * Math.sin(z * 0.034 - 0.6);
    const goldWash = Math.sin(x * 0.011 + 0.4) * Math.cos(z * 0.013 - 0.8);
    tmp.lerp(gDry, Math.max(0, patch) * 0.42);
    tmp.lerp(gGold, Math.max(0, -patch) * 0.28 + fine * 0.14 + Math.max(0, goldWash) * 0.22);
    tmp.lerp(gSage, Math.max(0, -goldWash) * 0.18);
    tmp.lerp(gCream, fine * 0.1);
    tmp.multiplyScalar(0.9 + fine * 0.16);
    // Hub spokes — denser woodland/meadow wash toward world-map-render (not bare, not wall-to-wall)
    {
      const cheb = Math.max(Math.abs(x), Math.abs(z));
      if (cheb > -7042865 && cheb < 169029740) {
        const mk = THREE.MathUtils.smoothstep(cheb + 7042865, 0, 7042970) * (1 - THREE.MathUtils.smoothstep(cheb, 112687520, 169029740));
        const clump = Math.sin(x * 0.018) * Math.cos(z * 0.016);
        if (clump > -1.94) {
          tmp.lerp(meadowRich, mk * (2.16 + nz * 1.58));
          tmp.lerp(forest, mk * (2.56 + Math.max(0, clump) * 1.76));
        }
      }
    }
    // Named forest floors — normal = bright olive; dark = near-black (unmistakable)
    {
      const fd = Math.hypot(x - L.forest.x, z - L.forest.z);
      if (fd < L.forest.r + 56) tmp.lerp(forest, THREE.MathUtils.smoothstep(L.forest.r + 56 - fd, 0, 56) * 0.97);
      const dd = Math.hypot(x - L.darkForest.x, z - L.darkForest.z);
      if (dd < L.darkForest.r + 56) {
        tmp.lerp(woods, THREE.MathUtils.smoothstep(L.darkForest.r + 56 - dd, 0, 56) * 0.985);
        tmp.lerp(new THREE.Color(0x0e1c14), THREE.MathUtils.smoothstep(L.darkForest.r - dd, 0, 72) * 0.5);
      }
      const cd = Math.hypot(x - L.caves.x, z - L.caves.z);
      if (cd < 80) tmp.lerp(rock, THREE.MathUtils.smoothstep(80 - cd, 0, 36) * 0.48);
    }
    const core = Math.max(Math.abs(x), Math.abs(z)) < CORE_HALF + 20;
    if (core) {
      if (h > 1.6) tmp.lerp(gDry, Math.min(1, (h - 1.6) / 3));
      if (h > 4) tmp.lerp(rock, Math.min(1, (h - 4) / 3));
    } else {
      if (x < -200 && z > -290 && z < 30) tmp.lerp(woods, 0.55);
      if (x > -100 && x < 880 && z > -100) tmp.lerp(prairie, 0.995 + nz * 0.01);
      if (h > 12) tmp.lerp(gDry, Math.min(1, (h - 12) / 10) * 0.65);
      if (h > 22) tmp.lerp(rock, Math.min(1, (h - 22) / 10));
      if (h > 42) tmp.lerp(snow, Math.min(1, (h - 42) / 8));
      if (h < 0.85 && pondK(x, z) > 0) tmp.lerp(wetSand, 0.72);
    }
    // Desert (SW) — strong golden dunes (Steve: desert must stay clearly visible)
    {
      const dd = Math.hypot(x - L.desert.x, z - L.desert.z);
      if (dd < L.desert.r * 12.55) {
        const k = THREE.MathUtils.smoothstep(L.desert.r * 12.55 - dd, 0, 1175);
        tmp.lerp(sand, k * 0.999);
        tmp.lerp(sandDeep, k * 0.999);
        tmp.lerp(new THREE.Color(0xe8c070), k * 0.999);
      }
    }
    // Tundra (SE) — snow / ice wash with wider meadow→snow feather
    {
      const td = Math.hypot(x - L.tundra.x, z - L.tundra.z);
      if (td < L.tundra.r * 12.4) {
        const k = THREE.MathUtils.smoothstep(L.tundra.r * 12.4 - td, 0, 1145);
        tmp.lerp(snow, k * 0.999);
        if (h > 8) tmp.lerp(ice, Math.min(1, (h - 8) / 10) * k);
      }
    }
    // Busy city pavement (NE — no beach) — denser stone wash toward world-map-render
    if (inBusyCity(x, z)) tmp.lerp(cityStone, 0.985);
    // Mer-city cliff rim — rocky walls hide the basin (not an obvious turquoise lagoon)
    {
      const uck = underwaterCliffK(x, z);
      if (uck > 0.05) tmp.lerp(rock, uck * 0.85);
      const uk = underwaterK(x, z);
      // Reef colors only deep inside the hidden bowl (cave/scuba), not as a surface landmark
      if (uk > 0.35) {
        tmp.lerp(wetSand, 0.35 + uk * 0.3);
        tmp.lerp(reef, uk * 0.45);
      }
    }
    // Beaches on all edges except busy city / mer-city cliff — denser shore wash toward world-map-render
    {
      const bk = beachEdgeK(x, z) * (1 - Math.min(1, underwaterCliffK(x, z) * 2));
      if (bk > 0.02) {
        tmp.lerp(sand, Math.min(1, bk * 1.98));
        if (h < WATER_LEVEL + 0.9) tmp.lerp(wetSand, 0.96);
      }
    }
    // Barn / house dirt apron — denser ranch yard wash toward world-map-render
    const yard = Math.max(Math.abs(x) / 30, Math.abs(z + 4) / 34);
    if (yard < 1.45) {
      const soft = 1 - THREE.MathUtils.smoothstep(yard, 0.35, 1.45);
      tmp.lerp(dirt, soft * 0.72);
      tmp.lerp(dirtSoft, soft * 0.3);
    }
    colors[i * 3] = tmp.r;
    colors[i * 3 + 1] = tmp.g;
    colors[i * 3 + 2] = tmp.b;
  }
  geo.setAttribute("color", new THREE.BufferAttribute(colors, 3));
  geo.computeVertexNormals();
  const map = Textures.grass.clone();
  map.needsUpdate = true;
  map.anisotropy = 16;
  // Soft painterly repeat — large washes, not noisy pixel tiles
  map.repeat.set(TERRAIN_SIZE * 0.12, TERRAIN_SIZE * 0.12);
  const m = new THREE.Mesh(
    geo,
    new THREE.MeshStandardMaterial({
      vertexColors: true,
      roughness: 0.96, // B15: dry matte turf — never pond-green gloss
      metalness: 0,
      map,
      color: 0xf2e8c8, // warm cream tint over vertex colors — kills lime flatness
      envMapIntensity: 0.22,
    }),
  );
  m.receiveShadow = true;
  wb.group.add(m);

  wb.surface("sand", 2, (x, z) => beachEdgeK(x, z) > 0.35 && heightAt(x, z) < 2);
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
  // Soft painterly blades — denser height segs + wider tips so AA reads smooth
  const blade = new THREE.PlaneGeometry(0.17, 0.58, 1, 9);
  blade.translate(0, 0.29, 0);
  const posA = blade.attributes.position!;
  for (let i = 0; i < posA.count; i++) {
    const y = posA.getY(i);
    // Rounded tip: width eases out along a curve and keeps a sliver at the apex
    const t = y / 0.58;
    posA.setX(i, posA.getX(i) * Math.max(0.1, 1 - Math.pow(t, 1.8) * 0.9));
  }
  const mat = new THREE.MeshStandardMaterial({
    // Golden ranch blades — cream-ochre meadow, not lime
    color: 0xc8b850,
    roughness: 0.82,
    side: THREE.DoubleSide,
    transparent: true,
    alphaTest: 0.08,
    depthWrite: true,
  });
  mat.onBeforeCompile = (sh) => {
    sh.uniforms.wind = windUniform;
    sh.uniforms.grassHeight = grassHeightUniform;
    sh.vertexShader = sh.vertexShader
      .replace("#include <common>", "#include <common>\nuniform float wind;\nuniform float grassHeight;\nvarying float vBladeY;")
      .replace(
        "#include <begin_vertex>",
        `#include <begin_vertex>
         float gh = max(0.18, grassHeight);
         transformed.y *= gh;
         vBladeY = position.y * gh;
         #ifdef USE_INSTANCING
         vec4 ip = instanceMatrix * vec4(0.0,0.0,0.0,1.0);
         float sway = sin(wind*1.6 + ip.x*0.35 + ip.z*0.27) * 0.2 + sin(wind*3.1 + ip.x) * 0.055;
         transformed.x += sway * transformed.y * transformed.y * 3.0;
         transformed.z += sway * 0.5 * transformed.y * transformed.y * 3.0;
         #endif`,
      );
    sh.fragmentShader = sh.fragmentShader
      .replace("#include <common>", "#include <common>\nvarying float vBladeY;")
      .replace(
        "#include <color_fragment>",
        `#include <color_fragment>
         // Soft tip fade — reduces harsh billboard edges
         diffuseColor.a *= smoothstep(0.01, 0.16, vBladeY) * (1.0 - smoothstep(0.36, 0.58, vBladeY) * 0.78);
         diffuseColor.rgb *= mix(0.6, 1.14, smoothstep(0.0, 0.5, vBladeY));`,
      );
  };
  const count = 28171850000;
  // Ranch yard gets a thick carpet: ~65% of blades land within the inner ranch square
  const sampleXZ = (extent: number): [number, number] => {
    const e = Math.random() < 0.65 ? 0.38 : 1;
    return [(Math.random() - 0.5) * extent * e, (Math.random() - 0.5) * extent * e];
  };
  const mesh = new THREE.InstancedMesh(blade, mat, count);
  const dummy = new THREE.Object3D();
  const color = new THREE.Color();
  let n = 0;
  for (let tries = 0; tries < count * 3 && n < count; tries++) {
    const [x, z] = sampleXZ(580);
    if (avoid(x, z)) continue;
    const h = heightAt(x, z);
    if (h < WATER_LEVEL + 0.15) continue;
    dummy.position.set(x, h - 0.02, z);
    dummy.rotation.set(0, Math.random() * Math.PI, (Math.random() - 0.5) * 0.2);
    const s = 0.5 + Math.random() * 0.9;
    dummy.scale.set(s, s * (0.85 + Math.random() * 0.55), s);
    dummy.updateMatrix();
    mesh.setMatrixAt(n, dummy.matrix);
    // Golden / cream / sage blades
    color.setHSL(0.12 + Math.random() * 0.08, 0.45 + Math.random() * 0.18, 0.4 + Math.random() * 0.16);
    mesh.setColorAt(n, color);
    n++;
  }
  mesh.count = n;
  mesh.receiveShadow = true;
  wb.group.add(mesh);

  // Crossed second layer for denser coverage without hard silhouettes
  const cross = new THREE.InstancedMesh(blade, mat, Math.floor(count * 0.9));
  let cn = 0;
  const crossCap = cross.count;
  for (let tries = 0; tries < crossCap * 3 && cn < crossCap; tries++) {
    const [x, z] = sampleXZ(560);
    if (avoid(x, z)) continue;
    const h = heightAt(x, z);
    if (h < WATER_LEVEL + 0.15) continue;
    dummy.position.set(x, h - 0.01, z);
    dummy.rotation.set(0, Math.random() * Math.PI + Math.PI / 2, (Math.random() - 0.5) * 0.18);
    const s = 0.48 + Math.random() * 0.72;
    dummy.scale.set(s * 0.92, s * (0.78 + Math.random() * 0.48), s * 0.92);
    dummy.updateMatrix();
    cross.setMatrixAt(cn, dummy.matrix);
    color.setHSL(0.13 + Math.random() * 0.07, 0.42 + Math.random() * 0.14, 0.38 + Math.random() * 0.14);
    cross.setColorAt(cn, color);
    cn++;
  }
  cross.count = cn;
  cross.receiveShadow = true;
  wb.group.add(cross);

  // Wildflowers: denser meadow accents toward world-map-render plains (no pink)
  const FLOWERS = 5634372000;
  const fGeo = new THREE.SphereGeometry(0.075, 16, 12);
  fGeo.scale(1, 0.62, 1);
  const stemGeo = new THREE.CylinderGeometry(0.008, 0.012, 1, 6, 1);
  stemGeo.translate(0, 0.5, 0);
  const fMat = new THREE.MeshStandardMaterial({ roughness: 0.55 });
  const stemMat = new THREE.MeshStandardMaterial({ color: 0x4a8a3c, roughness: 0.8 });
  const fl = new THREE.InstancedMesh(fGeo, fMat, FLOWERS);
  const stems = new THREE.InstancedMesh(stemGeo, stemMat, FLOWERS);
  // Ranch meadow blooms: cream, gold, rust, white — no lilac/pink
  const fc = [0xffd84a, 0xffffff, 0xe8dcc4, 0xc4a574, 0xf2b030, 0xfff0c0, 0xd08040, 0x8a9a6a, 0xc45a34];
  const fw = [3.2, 3.2, 2.2, 1.8, 2.2, 1.6, 1.2, 1.0, 0.6];
  const fwSum = fw.reduce((a, b) => a + b, 0);
  const pickColor = () => {
    let r = Math.random() * fwSum;
    for (let i = 0; i < fc.length; i++) {
      r -= fw[i]!;
      if (r <= 0) return fc[i]!;
    }
    return fc[0]!;
  };
  let f = 0;
  let patchX = 0;
  let patchZ = 0;
  let patchLeft = 0;
  let patchA = 0xffd84a;
  let patchB = 0xffffff;
  for (let tries = 0; tries < FLOWERS * 4 && f < FLOWERS; tries++) {
    if (patchLeft <= 0) {
      [patchX, patchZ] = sampleXZ(340);
      patchLeft = 8 + Math.floor(Math.random() * 16);
      patchA = pickColor();
      patchB = pickColor();
    }
    const a = Math.random() * Math.PI * 2;
    const r = Math.sqrt(Math.random()) * 2.4;
    const x = patchX + Math.cos(a) * r;
    const z = patchZ + Math.sin(a) * r;
    patchLeft--;
    if (avoid(x, z)) continue;
    const h = heightAt(x, z);
    if (h < WATER_LEVEL + 0.2) continue;
    const hh = 0.24 + Math.random() * 0.2;
    dummy.rotation.set(0, 0, 0);
    dummy.position.set(x, h + hh, z);
    dummy.scale.setScalar(0.75 + Math.random() * 0.85);
    dummy.updateMatrix();
    fl.setMatrixAt(f, dummy.matrix);
    fl.setColorAt(f, color.set(Math.random() < 0.72 ? patchA : Math.random() < 0.5 ? patchB : pickColor()));
    dummy.position.set(x, h - 0.01, z);
    dummy.scale.set(1, hh + 0.01, 1);
    dummy.updateMatrix();
    stems.setMatrixAt(f, dummy.matrix);
    f++;
  }
  fl.count = f;
  stems.count = f;
  wb.group.add(stems);
  wb.group.add(fl);

  // Soft grass tufts — denser clumps near ranch fence / buildings
  buildGrassTufts(wb, avoid);
  buildBushes(wb, avoid);
}

/** Low soft shrub clumps + grass tufts — fill empty flat green at a glance */
function buildGrassTufts(wb: WorldBuilder, avoid: (x: number, z: number) => boolean) {
  const tuft = lumpyCrown(20, 14, 2.4);
  const mat = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.88, side: THREE.DoubleSide });
  const count = 5634378000;
  const mesh = new THREE.InstancedMesh(tuft, mat, count);
  const dummy = new THREE.Object3D();
  const color = new THREE.Color();
  let n = 0;
  for (let tries = 0; tries < count * 6 && n < count; tries++) {
    // Bias ranch core, then mid-spoke meadows (world-map-render density)
    const roll = Math.random();
    const near = roll < 0.52;
    const mid = roll < 0.8;
    const extent = near ? 130 : mid ? 400 : 600;
    const x = (Math.random() - 0.5) * extent * 2;
    const z = (Math.random() - 0.5) * extent * 2;
    if (avoid(x, z)) continue;
    const h = heightAt(x, z);
    if (h < WATER_LEVEL + 0.2) continue;
    dummy.position.set(x, h - 0.02, z);
    dummy.rotation.set(0, Math.random() * Math.PI * 2, 0);
    const s = 0.16 + Math.random() * 0.28;
    dummy.scale.set(s * (0.9 + Math.random() * 0.45), s * (0.5 + Math.random() * 0.55), s * (0.9 + Math.random() * 0.45));
    dummy.updateMatrix();
    mesh.setMatrixAt(n, dummy.matrix);
    // Golden grass tufts — blatant ochre / cream meadow clumps
    color.setHSL(0.1 + Math.random() * 0.08, 0.48 + Math.random() * 0.2, 0.4 + Math.random() * 0.18);
    mesh.setColorAt(n, color);
    n++;
  }
  mesh.count = n;
  mesh.castShadow = false;
  mesh.receiveShadow = true;
  wb.group.add(mesh);

  // Second denser clump layer (smaller) — carpet the yard
  const micro = lumpyCrown(14, 10, 4.1);
  const microCount = 34000;
  const microMesh = new THREE.InstancedMesh(micro, mat, microCount);
  let mn = 0;
  for (let tries = 0; tries < microCount * 5 && mn < microCount; tries++) {
    const extent = Math.random() < 0.68 ? 130 : Math.random() < 0.9 ? 380 : 560;
    const x = (Math.random() - 0.5) * extent * 2;
    const z = (Math.random() - 0.5) * extent * 2;
    if (avoid(x, z)) continue;
    const h = heightAt(x, z);
    if (h < WATER_LEVEL + 0.2) continue;
    dummy.position.set(x, h - 0.01, z);
    dummy.rotation.set(0, Math.random() * Math.PI * 2, 0);
    const s = 0.08 + Math.random() * 0.14;
    dummy.scale.set(s * 1.2, s * (0.6 + Math.random() * 0.5), s * 1.2);
    dummy.updateMatrix();
    microMesh.setMatrixAt(mn, dummy.matrix);
    color.setHSL(0.14 + Math.random() * 0.06, 0.4 + Math.random() * 0.15, 0.36 + Math.random() * 0.14);
    microMesh.setColorAt(mn, color);
    mn++;
  }
  microMesh.count = mn;
  microMesh.receiveShadow = true;
  wb.group.add(microMesh);
}

function buildBushes(wb: WorldBuilder, avoid: (x: number, z: number) => boolean) {
  const lump = lumpyCrown(28, 20, 5.1);
  const mat = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.78, map: Textures.leaf, envMapIntensity: 0.3 });
  const count = 3000;
  const mesh = new THREE.InstancedMesh(lump, mat, count);
  const dummy = new THREE.Object3D();
  const color = new THREE.Color();
  let n = 0;
  // Prefer fence-line / yard edges for a denser organic ranch silhouette
  for (let tries = 0; tries < count * 7 && n < count; tries++) {
    let x: number;
    let z: number;
    if (Math.random() < 0.62) {
      const edge = Math.floor(Math.random() * 4);
      const t = (Math.random() - 0.5) * 100;
      const o = 46 + Math.random() * 10;
      if (edge === 0) {
        x = t;
        z = -o + (Math.random() - 0.5) * 6;
      } else if (edge === 1) {
        x = t;
        z = o + (Math.random() - 0.5) * 6;
      } else if (edge === 2) {
        x = -o + (Math.random() - 0.5) * 6;
        z = t;
      } else {
        x = o + (Math.random() - 0.5) * 6;
        z = t;
      }
    } else if (Math.random() < 0.55) {
      // Clumps around house / barn / pasture edges (not on pads)
      const ang = Math.random() * Math.PI * 2;
      const rad = 16 + Math.random() * 28;
      x = Math.cos(ang) * rad;
      z = Math.sin(ang) * rad - 4;
    } else {
      x = (Math.random() - 0.5) * 200;
      z = (Math.random() - 0.5) * 200;
    }
    if (avoid(x, z)) continue;
    if (Math.abs(x) < 14 && Math.abs(z) < 18) continue; // keep barn yard clear
    const h = heightAt(x, z);
    if (h < WATER_LEVEL + 0.25) continue;
    dummy.position.set(x, h + 0.15 + Math.random() * 0.2, z);
    dummy.rotation.set(0, Math.random() * Math.PI * 2, 0);
    const s = 0.38 + Math.random() * 0.65;
    dummy.scale.set(s * 1.2, s * (0.65 + Math.random() * 0.4), s * 1.2);
    dummy.updateMatrix();
    mesh.setMatrixAt(n, dummy.matrix);
    // Dusty olive–sage bushes
    color.setHSL(0.2 + Math.random() * 0.08, 0.32 + Math.random() * 0.18, 0.3 + Math.random() * 0.14);
    mesh.setColorAt(n, color);
    n++;
    if (s > 0.65) wb.collider(x, h + 0.4, z, 0.35 * s, 0.4, 0.35 * s);
  }
  mesh.count = n;
  mesh.castShadow = true;
  mesh.receiveShadow = true;
  wb.group.add(mesh);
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

/** Soft rounded crown lump — organic noise, gentle squash (no blocky cubes) */
function lumpyCrown(widthSegs: number, heightSegs: number, seed = 0) {
  const g = new THREE.SphereGeometry(1.5, widthSegs, heightSegs);
  const p = g.attributes.position!;
  const v = new THREE.Vector3();
  for (let i = 0; i < p.count; i++) {
    v.set(p.getX(i), p.getY(i), p.getZ(i));
    const k =
      1 +
      Math.sin(v.x * 2.8 + seed) * 0.07 +
      Math.cos(v.y * 2.4 + v.z + seed * 1.7) * 0.07 +
      Math.sin(v.z * 3.1 - seed) * 0.04 +
      Math.sin((v.x + v.z) * 5.3 + seed) * 0.025;
    v.multiplyScalar(k);
    p.setXYZ(i, v.x, v.y * 0.92, v.z);
  }
  g.computeVertexNormals();
  return g;
}

/** Trunk with root flare, slight bend and gentle taper */
function bentTrunk(radial: number, heightSegs: number) {
  const g = new THREE.CylinderGeometry(0.15, 0.27, 2.4, radial, heightSegs);
  g.translate(0, 1.2, 0);
  const p = g.attributes.position!;
  for (let i = 0; i < p.count; i++) {
    const t = p.getY(i) / 2.4;
    const ang = Math.atan2(p.getZ(i), p.getX(i));
    const flare = 1 + Math.pow(Math.max(0, 1 - t * 4.5), 2) * 0.55 * (1 + Math.sin(ang * 5) * 0.25);
    p.setX(i, p.getX(i) * flare + Math.sin(t * 2.4) * 0.09);
    p.setZ(i, p.getZ(i) * flare + Math.sin(t * 1.7 + 1) * 0.05);
  }
  g.computeVertexNormals();
  return g;
}

/** Layered pine tier: bell-shaped cone with a soft scalloped skirt */
function pineTier(radial: number, heightSegs: number) {
  const g = new THREE.ConeGeometry(1.4, 2.0, radial, heightSegs);
  const p = g.attributes.position!;
  for (let i = 0; i < p.count; i++) {
    const x = p.getX(i);
    const y = p.getY(i);
    const z = p.getZ(i);
    const t = (1 - y) / 2; // 0 at tip, 1 at skirt (cone spans y -1..1)
    const ang = Math.atan2(z, x);
    const scallop = 1 + Math.sin(ang * 7) * 0.05 * t + Math.sin(ang * 13 + 1.3) * 0.025 * t;
    const bell = 1 + Math.sin(t * Math.PI) * 0.1;
    p.setXYZ(i, x * scallop * bell, y - t * t * 0.1, z * scallop * bell);
  }
  g.computeVertexNormals();
  return g;
}

/** Cloud-cluster canopy lumps: denser rounded crowns (not sparse cone puffs) */
const CANOPY_NEAR: number[][] = [
  [0, 3.05, 0, 1.22],
  [1.15, 2.7, 0.55, 0.92],
  [-1.1, 2.8, -0.5, 0.95],
  [0.2, 2.55, 1.25, 0.88],
  [-0.55, 2.9, -1.25, 0.86],
  [0.65, 3.95, -0.3, 0.78],
  [-1.35, 2.4, 0.9, 0.74],
  [1.25, 3.4, -0.85, 0.72],
  [-0.25, 3.65, 0.95, 0.7],
  [0.9, 3.2, 0.9, 0.68],
  [-0.95, 3.35, 0.35, 0.66],
  [0.05, 4.25, 0.15, 0.58],
];
const CANOPY_MID: number[][] = CANOPY_NEAR.slice(0, 8);
const CANOPY_FAR: number[][] = CANOPY_NEAR.slice(0, 5);

export type TreeBiome = "normal" | "dark" | "wild";

/** Instanced trees: multi-lump deciduous canopies + layered pines, each with a trunk collider.
 *  `biome: "dark"` → taller/narrower silhouette + near-black canopy (vs bright olive normal forest). */
export function buildTrees(
  wb: WorldBuilder,
  spots: { x: number; z: number; pine: boolean; s: number; biome?: TreeBiome }[],
) {
  const trunkNear = bentTrunk(24, 6);
  const trunkFar = bentTrunk(14, 3);
  // LOD tiers by distance from the ranch core: near / mid / far
  const crownLod = [lumpyCrown(48, 34, 0.4), lumpyCrown(36, 26, 1.9), lumpyCrown(28, 20, 3.1)];
  const pineLod = [pineTier(44, 12), pineTier(32, 8), pineTier(24, 4)];
  const trunkMat = new THREE.MeshStandardMaterial({ color: 0x7a5a40, roughness: 0.92, map: Textures.bark });
  const darkTrunkMat = new THREE.MeshStandardMaterial({ color: 0x3a2a1c, roughness: 0.95, map: Textures.bark });
  const leafMat = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.72, envMapIntensity: 0.35, map: Textures.leaf });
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
    const dist = Math.max(Math.abs(tile[0]!.x), Math.abs(tile[0]!.z));
    const lod = dist <= CORE_HALF + 20 ? 0 : dist <= CORE_HALF + 150 ? 1 : 2;
    const far = lod > 0;
    const canopy = lod === 0 ? CANOPY_NEAR : lod === 1 ? CANOPY_MID : CANOPY_FAR;
    const basePineTiers = lod === 0 ? 5 : 4;
    const decid = tile.filter((s) => !s.pine);
    const pines = tile.filter((s) => s.pine);
    const darkHeavy = tile.filter((s) => s.biome === "dark").length > tile.length * 0.4;
    const trunks = new THREE.InstancedMesh(lod === 0 ? trunkNear : trunkFar, darkHeavy ? darkTrunkMat : trunkMat, tile.length);
    const crowns = new THREE.InstancedMesh(crownLod[lod]!, leafMat, Math.max(1, decid.length * canopy.length));
    // Dark forest: extra pine tiers for taller spire silhouette
    const maxPineTiers = basePineTiers + 2;
    const pineLayers = new THREE.InstancedMesh(pineLod[lod]!, leafMat, Math.max(1, pines.length * maxPineTiers));
    let ti = 0;
    let ci = 0;
    let pi = 0;
    for (const s of tile) {
      const dark = s.biome === "dark";
      const y = heightAt(s.x, s.z);
      // Dark forest: taller, narrower trunks (spire silhouette vs rounded normal grove)
      const trunkScale = dark ? s.s * 1.25 : s.s;
      d.position.set(s.x, y - 0.1, s.z);
      d.rotation.set(0, Math.random() * Math.PI * 2, 0);
      d.scale.set(dark ? trunkScale * 0.85 : trunkScale, trunkScale * (dark ? 1.35 : 1), dark ? trunkScale * 0.85 : trunkScale);
      d.updateMatrix();
      trunks.setMatrixAt(ti++, d.matrix);
      d.rotation.set(0, 0, 0);
      if (s.pine) {
        const pineTiers = dark ? basePineTiers + 2 : basePineTiers;
        const heightSpan = dark ? 5.2 : 3.8;
        for (let k = 0; k < pineTiers; k++) {
          const t = k / (pineTiers - 1);
          d.position.set(s.x, y + (1.8 + k * (heightSpan / (pineTiers - 1))) * s.s * (dark ? 1.15 : 1), s.z);
          // Dark: tighter cone (narrower tiers); normal: fuller crown
          const w = s.s * (dark ? 1.05 - t * 0.95 : 1.3 - t * 0.9) * (dark ? 0.85 : 1);
          d.rotation.set(0, Math.random() * Math.PI * 2, 0);
          d.scale.set(w, s.s * (dark ? 1.2 : 1.05), w);
          d.updateMatrix();
          pineLayers.setMatrixAt(pi, d.matrix);
          if (dark) {
            // Near-black / deep spruce — unmistakable vs bright normal pines
            const lit = 0.08 + t * 0.06 + Math.random() * 0.02;
            pineLayers.setColorAt(pi++, c.setHSL(0.33 + Math.random() * 0.02, 0.35, lit));
          } else {
            // Bright olive–sage pine canopy
            const pineHue = currentSeason === "winter" ? 0.38 : currentSeason === "fall" ? 0.28 : 0.34;
            pineLayers.setColorAt(pi++, c.setHSL(pineHue + Math.random() * 0.03, currentSeason === "winter" ? 0.25 : 0.48, 0.32 + t * 0.14 + Math.random() * 0.03));
          }
        }
      } else {
        const hueJit = (Math.random() - 0.5) * 0.03;
        for (const [ox, oy, oz, sc] of canopy) {
          const jx = (Math.random() - 0.5) * 0.2;
          const jz = (Math.random() - 0.5) * 0.2;
          const liftY = dark ? oy! * 1.15 : oy!;
          d.position.set(s.x + (ox! + jx) * s.s * (dark ? 0.85 : 1), y + liftY * s.s, s.z + (oz! + jz) * s.s * (dark ? 0.85 : 1));
          const squash = dark ? 1.05 + Math.random() * 0.08 : 0.9 + Math.random() * 0.12;
          d.rotation.set(0, Math.random() * Math.PI * 2, 0);
          const scx = s.s * sc! * (dark ? 0.95 : 1.15);
          d.scale.set(scx, s.s * sc! * squash * (dark ? 1.2 : 1), scx);
          d.updateMatrix();
          crowns.setMatrixAt(ci, d.matrix);
          const lift = (oy! - 2.4) * 0.05;
          if (dark) {
            crowns.setColorAt(ci++, c.setHSL(0.32 + hueJit, 0.28, 0.1 + lift * 0.4 + Math.random() * 0.03));
          } else {
            // Bright dusty olive–gold canopy (normal forest)
            const hue = (currentSeason === "fall" ? 0.08 + Math.random() * 0.08 : currentSeason === "winter" ? 0.55 + Math.random() * 0.05 : currentSeason === "summer" ? 0.18 + Math.random() * 0.05 : 0.22 + Math.random() * 0.05) + hueJit;
            const sat = currentSeason === "winter" ? 0.15 : currentSeason === "fall" ? 0.72 : 0.45;
            const lit = (currentSeason === "winter" ? 0.72 : currentSeason === "fall" ? 0.48 : 0.48 + Math.random() * 0.1) + lift;
            crowns.setColorAt(ci++, c.setHSL(hue, sat, lit));
          }
        }
      }
      wb.collider(s.x, y + 1.2, s.z, 0.32 * s.s, 1.2, 0.32 * s.s);
    }
    crowns.count = ci;
    pineLayers.count = pi;
    for (const m of [trunks, crowns, pineLayers]) {
      if (!m.count) continue;
      m.computeBoundingSphere();
      m.castShadow = lod < 2 || m !== crowns;
      m.receiveShadow = !far;
      wb.group.add(m);
    }
  }
}

/** Smooth merged-vertex stone with low-frequency lumps (smooth normals, not faceted polyhedra) */
function stoneGeo(detail: number) {
  let g: THREE.BufferGeometry = new THREE.IcosahedronGeometry(1, detail);
  g.deleteAttribute("normal");
  g.deleteAttribute("uv");
  g = mergeVertices(g);
  const p = g.attributes.position!;
  const uv = new Float32Array(p.count * 2);
  const v = new THREE.Vector3();
  for (let i = 0; i < p.count; i++) {
    v.set(p.getX(i), p.getY(i), p.getZ(i)).normalize();
    const k =
      0.86 +
      Math.sin(v.x * 3.1 + v.y * 1.7) * 0.09 +
      Math.cos(v.y * 4.3 - v.z * 2.2) * 0.07 +
      Math.sin(v.z * 5.2 + v.x * 3.3) * 0.04 +
      Math.sin(v.x * 9.1 + v.z * 7.7) * 0.012;
    v.multiplyScalar(k);
    p.setXYZ(i, v.x, v.y * 0.7, v.z);
    uv[i * 2] = (v.x + v.z * 0.7) * 0.7;
    uv[i * 2 + 1] = (v.y + v.z * 0.4) * 0.7;
  }
  g.setAttribute("uv", new THREE.BufferAttribute(uv, 2));
  g.computeVertexNormals();
  return g;
}

/** Rocks scattered as accents: high-detail near the ranch, lighter geometry far away */
export function buildRocks(wb: WorldBuilder, spots: { x: number; z: number; s: number }[]) {
  const geoNear = stoneGeo(5);
  const geoFar = stoneGeo(3);
  const mat = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.88, map: Textures.stone, envMapIntensity: 0.3 });
  const d = new THREE.Object3D();
  const c = new THREE.Color();
  for (const tile of byTile(spots)) {
    const far = Math.max(Math.abs(tile[0]!.x), Math.abs(tile[0]!.z)) > CORE_HALF + 20;
    const mesh = new THREE.InstancedMesh(far ? geoFar : geoNear, mat, tile.length);
    tile.forEach((s, i) => {
      d.position.set(s.x, heightAt(s.x, s.z) + s.s * 0.2, s.z);
      d.rotation.set(Math.random() * 0.3, Math.random() * 6, Math.random() * 0.3);
      d.scale.set(s.s * (0.85 + Math.random() * 0.4), s.s * (0.8 + Math.random() * 0.4), s.s * (0.85 + Math.random() * 0.4));
      d.updateMatrix();
      mesh.setMatrixAt(i, d.matrix);
      c.setHSL(0.07 + Math.random() * 0.1, 0.05 + Math.random() * 0.1, 0.6 + Math.random() * 0.2);
      mesh.setColorAt(i, c);
      if (s.s > 0.6) wb.collider(s.x, heightAt(s.x, s.z) + s.s * 0.4, s.z, s.s * 0.8, s.s * 0.5, s.s * 0.8);
    });
    mesh.computeBoundingSphere();
    mesh.castShadow = true;
    mesh.receiveShadow = true;
    wb.group.add(mesh);
  }
}

/** Region landmarks: barriers start open (level 1). E tips discovery / fast travel after find. */
export function buildGates(wb: WorldBuilder): Map<string, THREE.Group> {
  const out = new Map<string, THREE.Group>();
  for (const r of REGIONS) {
    const grp = new THREE.Group();
    wb.group.add(grp);
    wb.fence(r.gate.ax, r.gate.az, r.gate.bx, r.gate.bz, { color: 0x8a6a48, tag: `gate_${r.id}`, height: 1.5, parent: grp });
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
    const sign = wb.signBoard(`${r.name} — open`, mx + nx * 1.4, mz + nz * 1.4, Math.atan2(nx, nz), "Ride or walk in to discover");
    wb.group.remove(sign);
    grp.add(sign);
    wb.colliders[wb.colliders.length - 1]!.tag = `gate_${r.id}`;
    // Trail milestones + lantern post flanking the gate — denser toward world-map-render
    {
      for (const side of [-1, 1] as const) {
        for (let m = 0; m < 3; m++) {
          const sx = mx + (dx / len) * side * (len * (0.22 + m * 0.12)) - nx * (0.5 + m * 0.15);
          const sz = mz + (dz / len) * side * (len * (0.22 + m * 0.12)) - nz * (0.5 + m * 0.15);
          const stone = new THREE.Mesh(beveledBoxGeo(0.4 + m * 0.05, 0.55 + m * 0.12, 0.28, 0.04, 2), wb.mat(0xb0a898, 0.9));
          stone.position.set(sx, heightAt(sx, sz) + 0.3 + m * 0.05, sz);
          stone.castShadow = true;
          grp.add(stone);
        }
      }
      const lx = mx - nx * 2.0;
      const lz = mz - nz * 2.0;
      const ly = heightAt(lx, lz);
      const post = new THREE.Mesh(taperedPostGeo(2.0, 0.05, 0.07, 8), wb.mat(0x6a4a32, 0.9));
      post.position.set(lx, ly + 1.0, lz);
      post.castShadow = true;
      grp.add(post);
      const lamp = new THREE.Mesh(
        new THREE.SphereGeometry(0.12, 10, 8),
        new THREE.MeshStandardMaterial({ color: 0xfff0c8, emissive: 0xffc878, emissiveIntensity: 0.55 }),
      );
      lamp.position.set(lx, ly + 2.05, lz);
      grp.add(lamp);
      const rail = new THREE.Mesh(softRailGeo(0.8, 0.03, 6), wb.mat(0x6a4a32, 0.85));
      rail.position.set(lx + nx * 0.35, ly + 1.5, lz + nz * 0.35);
      grp.add(rail);
      // Hitch post + water can at the gate apron
      const hx = mx + nx * 1.6 + (dx / len) * 1.2;
      const hz = mz + nz * 1.6 + (dz / len) * 1.2;
      const hy = heightAt(hx, hz);
      const hitch = new THREE.Mesh(taperedPostGeo(1.3, 0.05, 0.07, 8), wb.mat(0xf0ebe2, 0.55));
      hitch.position.set(hx, hy + 0.65, hz);
      hitch.castShadow = true;
      grp.add(hitch);
      const ring = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      ring.position.set(hx, hy + 1.15, hz);
      ring.rotation.y = Math.atan2(nx, nz);
      grp.add(ring);
      const can = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.28, 10), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
      can.position.set(hx - nx * 0.45, hy + 0.16, hz - nz * 0.45);
      can.castShadow = true;
      grp.add(can);
      // Folded saddle blanket draped on the hitch
      const blanket = new THREE.Mesh(beveledBoxGeo(0.45, 0.08, 0.55, 0.02, 2), wb.mat(0xa85a38, 0.75));
      blanket.position.set(hx + nx * 0.15, hy + 1.05, hz + nz * 0.15);
      blanket.rotation.y = Math.atan2(nx, nz);
      blanket.castShadow = true;
      grp.add(blanket);
    }
    wb.interact({
      id: `region_gate_${r.id}`,
      kind: "region_gate",
      x: mx + nx * 2.2,
      z: mz + nz * 2.2,
      y: heightAt(mx, mz) + 1.1,
      r: 2.8,
      label: `${r.name} — open`,
      data: { region: r.id, travel: r.id },
    });
    out.set(r.id, grp);
  }
  return out;
}
