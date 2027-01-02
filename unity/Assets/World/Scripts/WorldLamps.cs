using UnityEngine;

namespace World
{
    /// <summary>
    /// Street lamps that light the towns and the city after dark (townsfolk thread's ask, B756). Kept cheap for the
    /// 3 GB iPad: the lamps are only a list of points; a small pool of shadowless point lights sits on the lamps
    /// nearest the camera, and a pool of soft glow quads (a halo at each lamp head and a pool of light on the ground)
    /// covers the lamps farther off. Nothing exists by day, and nothing is lit unless a lamp is within reach.
    /// </summary>
    public class WorldLamps : MonoBehaviour
    {
        public Vector3[] lamps;             // lamp bases, world space (set by WorldTown from props.json)
        public float[] heads;               // each lamp's own height when it is not a street lamp (B1552): 0 = headHeight, below 0 = no halo; under 2 m = a glow alone (a floodlight rack), over 10 m = a floodlight (B1662); 2 to 2.2 m = a small lantern by a house door, with no pool on the ground (B1663)
        public bool[] level;                // stands on a level street of the city, where its light on the ground may reach far (B2453)
        public Shader ground;               // CityLife/LampGround: a lamp's light on the ground itself (B2453); none = the painted dot
        public Material glow;               // soft warm dot, alpha blended (made by WorldTown)
        public float headHeight = 3.45f;    // the bulb of StreetLamp.fbx
        public float lightRange = 24f;
        public float lightPower = 16f;
        public float lightReach = 75f;      // real lights only on lamps this near
        public float glowReach = 320f;      // halos and ground pools out to here
        public int maxLights = 6;
        public int maxGlows = 40;
        public Material[] windows;          // window glass of the houses and shops (B759): lit from inside after dark
        public float windowGlow = 0.85f;
        public Material[] signs;            // shop name boards and landmark letters (B1420): lamp-lit after dark
        public float signGlow = 0.8f;
        public Material[] facades;          // the city's wall pictures (B2116): rooms lit behind some of their windows after dark
        public Vector4[] facadeWindows;     // each one's window width and height (of a bay), gap above it, and number of bars
        public Vector4[] facadeBays;        // bays and floors in the picture; z = 1 for offices
        public float[] facadeDim;           // how much of each picture's brightness is left at night (B2191; none = all of it)
        public Shader facadeNight;          // World/CityNight
        Shader[] signLit; Color[] signTint; Shader unlit;

        static readonly Color Warm = new Color(1f, 0.83f, 0.56f);
        static readonly Color Flood = new Color(0.96f, 0.98f, 1f);       // stadium floodlights: a clean white
        const float GlowOnly = 2f, PorchTo = 2.2f, TallFrom = 6f, FloodFrom = 10f;       // head heights that mark a rack's glow, a street light high over a crossing (B2210) and a floodlight
        static readonly Color Lamplight = new Color(1f, 0.56f, 0.20f);   // in true light (1, 0.7, 0.4 came out cream): a room lit by lamps, seen through the glass
        static readonly Color SignLight = new Color(1f, 0.90f, 0.74f);   // a warm floodlight on a painted board
        float windowsAt = -1f;

        Light[] lights;
        Transform[] halos, pools;
        MeshRenderer[] haloR, poolR;
        Material haloMat, poolMat;
        float[] poolShown, poolNight;       // how strong each pool was last drawn
        int[] poolLamp;                     // and for which lamp
        MaterialPropertyBlock poolTint;
        Mesh quad, disc;
        int[] order;
        float[] dist;
        float nextSort;
        Transform holder;

        /// <summary>0 by day, 1 once it is dark: the lamps come on through dusk.</summary>
        public static float NightAmount()
        {
            var clock = Ranch.RanchClock.Instance;
            return clock == null ? 0f : 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.3f, 0.75f, clock.Daylight));
        }

        void LateUpdate()
        {
            var cam = Camera.main;
            ReadyNightWalls(cam);
            if (cam == null || lamps == null || lamps.Length == 0) return;
            float night = NightAmount();
            if (night <= 0.01f)
            {
                SetWindows(0f);
                Ranch.RanchClock.StreetGlow = 0f;
                if (holder != null && holder.gameObject.activeSelf) holder.gameObject.SetActive(false);
                return;
            }
            Show(cam.transform.position, cam.transform.rotation, night, Time.unscaledTime >= nextSort);
            SetWindows(night);
            Ranch.RanchClock.StreetGlow = Mathf.MoveTowards(Ranch.RanchClock.StreetGlow, Street(), Time.deltaTime * 0.4f);
            if (Time.unscaledTime < nextSort) return;
            nextSort = Time.unscaledTime + 0.4f;
            if (facadesOf == this) Shader.SetGlobalFloat(CityAwakeId, LitShare());     // windows go dark one by one toward midnight
        }

        static readonly int UnderId = Shader.PropertyToID("_Under"), LampId = Shader.PropertyToID("_Lamp"), PoolId = Shader.PropertyToID("_Pool");
        bool lit;                           // the pools use CityLife/LampGround

        /// <summary>What lights level ground with no lamp near: the sky and the moon, in true light.</summary>
        static Vector4 Under()
        {
            Color a = RenderSettings.ambientSkyColor.linear;
            var moon = RenderSettings.sun;
            if (moon != null && moon.isActiveAndEnabled) a += moon.color.linear * (moon.intensity * 0.7f * Mathf.Max(0f, -moon.transform.forward.y));
            return new Vector4(Mathf.Max(a.r, 0.015f), Mathf.Max(a.g, 0.015f), Mathf.Max(a.b, 0.015f), 0f);
        }

        /// <summary>The share of its full strength a real light has this far from you: it fades in over the last third of the reach,
        /// so a light handed to a nearer lamp never pops.</summary>
        float Share(float away) => 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(lightReach * 0.65f, lightReach, away));

        /// <summary>Places the lights and glows for a viewer. Called every frame at night; the editor's night stills
        /// call it once (then <see cref="Clear"/>).</summary>
        public void Show(Vector3 eye, Quaternion look, float night, bool resort = true)
        {
            if (lamps == null || lamps.Length == 0) return;
            Build();
            if (!holder.gameObject.activeSelf) { holder.gameObject.SetActive(true); resort = true; }
            if (resort) Sort(eye);

            haloMat.SetColor("_BaseColor", new Color(Warm.r, Warm.g, Warm.b, 1f * night));
            if (lit) poolMat.SetVector(UnderId, Under());
            else poolMat.SetColor("_BaseColor", new Color(Warm.r, Warm.g, Warm.b, 0.13f * night));      // in true color 0.42 hid the paving under a flat beige patch (B2304)
            for (int k = 0; k < lights.Length; k++)
            {
                int i = k < order.Length ? order[k] : -1;
                bool on = i >= 0 && dist[i] < lightReach && Mathf.Abs(Head(i)) >= GlowOnly && (k < 3 || !DeviceFit.HeatGuard.Lighter);   // three real lights while the phone draws less (B2042)
                if (lights[k].enabled != on) lights[k].enabled = on;
                if (!on) continue;
                float up = Mathf.Abs(Head(i));
                bool flood = up >= FloodFrom, porch = up < PorchTo;
                lights[k].transform.position = lamps[i] + Vector3.up * (up - 0.25f);
                bool tall = up >= TallFrom && !flood;
                lights[k].range = flood ? up * 2.6f : porch ? 9f : tall ? lightRange * 1.4f : lightRange;
                lights[k].color = flood ? Flood : Warm;
                lights[k].intensity = (flood ? 0.75f * up * up : porch ? 2.4f : tall ? lightPower * 2.8f : lightPower) * night * Share(dist[i]);
            }
            for (int k = 0; k < halos.Length; k++)
            {
                int i = k < order.Length ? order[k] : -1;
                bool on = i >= 0 && dist[i] < glowReach;
                bool ring = on && Head(i) > 0f;
                bool pool = on && Mathf.Abs(Head(i)) >= PorchTo && Mathf.Abs(Head(i)) < FloodFrom;   // light on the ground
                if (haloR[k].enabled != ring) haloR[k].enabled = ring;
                if (poolR[k].enabled != pool) poolR[k].enabled = pool;
                if (!on) continue;
                bool high = Mathf.Abs(Head(i)) >= TallFrom;
                float wide = high ? 30f : 19f;                                            // higher up, a wider pool
                if (pool && lit)
                {
                    bool flat = level != null && i < level.Length && level[i];
                    float power = high ? lightPower * 2.8f : lightPower, up = Mathf.Abs(Head(i)) - 0.25f, peak = power / (up * up);
                    wide = flat ? (high ? 72f : 34f) : 19f;
                    float real = k < lights.Length && lights[k].enabled ? night * Share(dist[i]) : 0f;
                    if (poolLamp[k] != i || Mathf.Abs(real - poolShown[k]) > 0.01f || Mathf.Abs(night - poolNight[k]) > 0.01f)
                    {
                        poolLamp[k] = i; poolShown[k] = real; poolNight[k] = night;
                        poolTint.SetVector(LampId, new Vector4(power, up, high ? lightRange * 1.4f : lightRange, real));
                        poolTint.SetVector(PoolId, new Vector4(high ? peak : peak * 0.6f, high ? 24f : 7f, wide * 0.5f, 0.75f * night));       // 0.75: where two lamps' light overlaps, the patches multiply
                        poolR[k].SetPropertyBlock(poolTint);
                    }
                }
                else if (pool)
                {
                    // Where a real light falls on the ground the painted pool only hid the paving under a haze (B2343), so it
                    // is faint there and takes over as the real light fades out with distance.
                    bool real = k < lights.Length && lights[k].enabled;
                    float show = night * (real ? Mathf.Lerp(0.25f, 1f, Mathf.InverseLerp(lightReach * 0.65f, lightReach, dist[i])) : 1f);
                    if (Mathf.Abs(show - poolShown[k]) > 0.01f)
                    {
                        poolShown[k] = show;
                        poolTint.SetColor(BaseColorId, new Color(Warm.r, Warm.g, Warm.b, 0.13f * show));
                        poolR[k].SetPropertyBlock(poolTint);
                    }
                }
                Vector3 head = lamps[i] + Vector3.up * Mathf.Abs(Head(i));
                float s = Mathf.Lerp(2.2f, 6f, Mathf.InverseLerp(10f, 250f, dist[i]));   // holds its size on screen a little
                halos[k].SetPositionAndRotation(head, look);
                halos[k].localScale = new Vector3(s, s, s);
                pools[k].position = lamps[i] + Vector3.up * (lit && high ? 0.25f : 0.09f);     // a light over the road lights the sidewalk beside it too
                if (pools[k].localScale.x != wide) pools[k].localScale = new Vector3(wide, wide, wide);
            }
        }

        /// <summary>How much of a lit street this is (B2116): 1 with about eight lamps close by, 0 in open country.</summary>
        public float Street()
        {
            if (order == null || dist == null) return 0f;
            float sum = 0f;
            for (int k = 0; k < order.Length && k < 24; k++) sum += 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(40f, 130f, dist[order[k]]));
            return Mathf.Clamp01(sum / 8f);
        }

        float Head(int i) => heads != null && i < heads.Length && heads[i] != 0f ? heads[i] : headHeight;

        /// <summary>Removes the pooled lights and glows (the editor's stills leave nothing behind in the scene).</summary>
        public void Clear()
        {
            SetWindows(0f);
            Ranch.RanchClock.StreetGlow = 0f;
            if (holder != null)
            {
                if (Application.isPlaying) Destroy(holder.gameObject); else DestroyImmediate(holder.gameObject);
            }
            holder = null;
            DestroyNow(haloMat); DestroyNow(poolMat); DestroyNow(quad); DestroyNow(disc);
            haloMat = poolMat = null; quad = disc = null; lights = null;
        }

        /// <summary>Lights the window glass from inside: black by day, warm lamplight once it is dark. Only touches
        /// the materials when the amount changes, so a still night costs nothing.</summary>
        public void SetWindows(float night)
        {
            if (windows == null || Mathf.Abs(night - windowsAt) < 0.01f) return;
            windowsAt = night;
            var c = Lamplight * (windowGlow * night);
            foreach (var w in windows)
                if (w != null && w.HasProperty("_EmissionColor")) w.SetColor("_EmissionColor", c);
            SetSigns(night);
            SetFacades(night);
        }

        GameObject nightCard;
        bool nightReady;

        /// <summary>Draws one speck with the night walls' shader behind the loading card, so the graphics chip builds its program then
        /// and not at the first dusk, with the game standing still (performance thread, Jan 1, 2027).</summary>
        void ReadyNightWalls(Camera cam)
        {
            if (nightReady) return;
            if (!Ranch.LoadCard.Up)
            {
                if (nightCard == null) return;
                DestroyNow(nightCard.GetComponent<MeshRenderer>().sharedMaterial);
                DestroyNow(nightCard.GetComponent<MeshFilter>().sharedMesh);
                DestroyNow(nightCard);
                nightReady = true;
                return;
            }
            if (cam == null || facadeNight == null || !facadeNight.isSupported || facades == null || facades.Length == 0 || facades[0] == null) return;
            if (nightCard == null)
            {
                // the same parts to each corner as a wall: place, normal, tangent and picture spot
                var card = new Mesh { name = "NightWallCard", hideFlags = HideFlags.DontSave };
                card.vertices = new[] { new Vector3(-0.5f, -0.5f, 0f), new Vector3(-0.5f, 0.5f, 0f), new Vector3(0.5f, 0.5f, 0f), new Vector3(0.5f, -0.5f, 0f) };
                card.normals = new[] { Vector3.back, Vector3.back, Vector3.back, Vector3.back };
                card.tangents = new[] { new Vector4(1f, 0f, 0f, -1f), new Vector4(1f, 0f, 0f, -1f), new Vector4(1f, 0f, 0f, -1f), new Vector4(1f, 0f, 0f, -1f) };
                card.uv = new[] { new Vector2(0f, 0f), new Vector2(0f, 1f), new Vector2(1f, 1f), new Vector2(1f, 0f) };
                card.triangles = new[] { 0, 1, 2, 0, 2, 3 };
                card.RecalculateBounds();
                nightCard = new GameObject("Night wall card") { hideFlags = HideFlags.DontSave };
                nightCard.AddComponent<MeshFilter>().sharedMesh = card;
                var r = nightCard.AddComponent<MeshRenderer>();
                r.sharedMaterial = new Material(facades[0]) { shader = facadeNight, hideFlags = HideFlags.DontSave };
                r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            }
            float away = cam.nearClipPlane * 2f + 0.05f;
            nightCard.transform.SetPositionAndRotation(cam.transform.position + cam.transform.forward * away, cam.transform.rotation);
            nightCard.transform.localScale = Vector3.one * (away * 0.02f);
        }

        static WorldLamps facadesOf;        // who has the city's walls on the night shader now
        static readonly int BaseColorId = Shader.PropertyToID("_BaseColor");
        Shader[] facadeDay;
        Color[] facadeColor;                // and their own colors by day
        static readonly int CityNightId = Shader.PropertyToID("_CityNight"), CityAwakeId = Shader.PropertyToID("_CityAwake");

        /// <summary>After dark the city's walls take World/CityNight, which lights rooms behind some of the windows in their
        /// picture (they were all black at night, B2116); by day their own shader is back.</summary>
        public void SetFacades(float night)
        {
            if (facades == null || facadeNight == null || !facadeNight.isSupported) return;
            bool on = night > 0.05f;
            Shader.SetGlobalFloat(CityNightId, night);                  // back to 0 by day too: the traffic signals read it (B2341)
            if (on) Shader.SetGlobalFloat(CityAwakeId, LitShare());
            if (on == (facadesOf != null)) return;
            if (!on) { DayFacades(); return; }
            facadeDay = new Shader[facades.Length];
            facadeColor = new Color[facades.Length];
            for (int i = 0; i < facades.Length; i++)
            {
                var m = facades[i];
                if (m == null) continue;
                facadeDay[i] = m.shader;
                facadeColor[i] = m.GetColor(BaseColorId);
                int queue = m.renderQueue;
                m.shader = facadeNight;
                m.renderQueue = queue;
                float dim = facadeDim != null && i < facadeDim.Length ? facadeDim[i] : 1f;
                Color c = facadeColor[i];
                if (dim < 1f) m.SetColor(BaseColorId, new Color(c.r * dim, c.g * dim, c.b * dim, c.a));
                if (facadeWindows != null && i < facadeWindows.Length) m.SetVector("_Window", facadeWindows[i]);
                if (facadeBays != null && i < facadeBays.Length) { m.SetVector("_Bays", facadeBays[i]); m.SetFloat("_Office", facadeBays[i].z); }
            }
            facadesOf = this;
        }

        /// <summary>The part of the city's windows that are lit at an hour: most in the evening, few in the small hours.</summary>
        static float LitShare()
        {
            float hour = Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.hour : 21f;
            if (hour >= 12f) return Mathf.Lerp(0.42f, 0.24f, Mathf.InverseLerp(21.5f, 24f, hour));
            return hour < 4.5f ? Mathf.Lerp(0.24f, 0.07f, Mathf.InverseLerp(0f, 2f, hour)) : Mathf.Lerp(0.07f, 0.35f, Mathf.InverseLerp(4.5f, 6.5f, hour));
        }

        /// <summary>Gives the city's walls their own shader back. Style.StyleLook calls it before it changes the look, so it finds
        /// them as they are by day; they light up again on the next frame after dark.</summary>
        public static void DayFacades()
        {
            var w = facadesOf;
            facadesOf = null;
            if (w == null || w.facades == null || w.facadeDay == null) return;
            for (int i = 0; i < w.facades.Length && i < w.facadeDay.Length; i++)
            {
                var m = w.facades[i];
                if (m == null || w.facadeDay[i] == null) continue;
                int queue = m.renderQueue;
                m.shader = w.facadeDay[i];
                if (w.facadeColor != null && i < w.facadeColor.Length) m.SetColor(BaseColorId, w.facadeColor[i]);
                m.renderQueue = queue;
            }
            w.windowsAt = -1f;
        }

        /// <summary>Lights the shop name boards and the landmarks' letters after dark (B1420), as if a lamp shines on
        /// each board. URP Lit emission doesn't show in the Unity stills (B1095, and the night windows read faint), so after
        /// dusk each sign material switches to URP Unlit at its own paint (the board's picture, a letter's color) at a
        /// lamp-lit brightness, and back to Lit by day, so by day the signs look as they always did.</summary>
        public void SetSigns(float night)
        {
            if (signs == null) return;
            if (signLit == null || signLit.Length != signs.Length)
            {
                signLit = new Shader[signs.Length]; signTint = new Color[signs.Length];
                for (int i = 0; i < signs.Length; i++)
                    if (signs[i] != null) { signLit[i] = signs[i].shader; signTint[i] = signs[i].GetColor("_BaseColor"); }
                unlit = Shader.Find("Universal Render Pipeline/Unlit");
            }
            bool on = night > 0.05f && unlit != null;
            for (int i = 0; i < signs.Length; i++)
            {
                var m = signs[i];
                if (m == null || signLit[i] == null) continue;
                var sh = on ? unlit : signLit[i];
                if (m.shader != sh) m.shader = sh;
                var c = on ? signTint[i] * SignLight * Mathf.Lerp(0.3f, signGlow, night) : signTint[i];
                c.a = signTint[i].a;
                m.SetColor("_BaseColor", c);
            }
        }

        static void DestroyNow(Object o)
        {
            if (o == null) return;
            if (Application.isPlaying) Destroy(o); else DestroyImmediate(o);
        }

        void OnDestroy() => Clear();

        float lastSortAt = -1f; Vector3 lastSortEye;

        void Sort(Vector3 eye)
        {
            int n = lamps.Length;
            if (order == null || order.Length != n)
            {
                order = new int[n];
                dist = new float[n];
                for (int i = 0; i < n; i++) order[i] = i;
            }
            bool fresh = lastSortAt < 0f;
            for (int i = 0; i < n; i++) dist[i] = Vector3.Distance(eye, lamps[i]);
            if (fresh || Vector3.Distance(eye, lastSortEye) > 300f) { System.Array.Sort(order, (a, b) => dist[a].CompareTo(dist[b])); lastSortAt = 0f; lastSortEye = eye; return; }   // the first time and after a jump
            lastSortEye = eye;
            // The order is kept from last time and the viewer has moved only a little, so an insertion sort is nearly
            // one pass over the lamps, with nothing to throw away (B2042; Array.Sort with a comparer ran over 2,000
            // lamps every 0.4 s and made garbage each time).
            for (int i = 1; i < n; i++)
            {
                int o = order[i]; float d = dist[o]; int j = i - 1;
                while (j >= 0 && dist[order[j]] > d) { order[j + 1] = order[j]; j--; }
                order[j + 1] = o;
            }
        }

        void Build()
        {
            if (holder != null && lights != null) return;
            var go = new GameObject("Lamp Light") { hideFlags = HideFlags.DontSave };
            holder = go.transform;
            holder.SetParent(transform, false);

            // fewer real lights on small-memory devices (the 3 GB iPad)
            int nl = Mathf.Max(1, SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize < 3600 ? Mathf.Min(maxLights, 4) : maxLights);
            lights = new Light[nl];
            for (int k = 0; k < nl; k++)
            {
                var lg = new GameObject("Lamp") { hideFlags = HideFlags.DontSave };
                lg.transform.SetParent(holder, false);
                var l = lg.AddComponent<Light>();
                l.type = LightType.Point;
                l.color = Warm;
                l.range = lightRange;
                l.shadows = LightShadows.None;
                l.enabled = false;
                lights[k] = l;
            }

            quad = new Mesh { name = "LampGlow", hideFlags = HideFlags.DontSave };
            quad.vertices = new[] { new Vector3(-0.5f, -0.5f, 0f), new Vector3(0.5f, -0.5f, 0f), new Vector3(0.5f, 0.5f, 0f), new Vector3(-0.5f, 0.5f, 0f) };
            quad.uv = new[] { new Vector2(0f, 0f), new Vector2(1f, 0f), new Vector2(1f, 1f), new Vector2(0f, 1f) };
            quad.triangles = new[] { 0, 2, 1, 0, 3, 2, 0, 1, 2, 0, 2, 3 };   // both faces
            quad.RecalculateBounds();
            // The light on the ground is round: twelve sides just outside the circle, a fifth less to paint than the square (B2453).
            disc = new Mesh { name = "LampDisc", hideFlags = HideFlags.DontSave };
            var rim = new Vector3[12]; var at = new Vector2[12]; var fan = new int[30];
            for (int q = 0; q < 12; q++)
            {
                float turn = q * Mathf.PI / 6f, far = 0.5f / Mathf.Cos(Mathf.PI / 12f);
                rim[q] = new Vector3(Mathf.Cos(turn) * far, Mathf.Sin(turn) * far, 0f);
                at[q] = new Vector2(0.5f + rim[q].x, 0.5f + rim[q].y);
                if (q < 10) { fan[q * 3] = 0; fan[q * 3 + 1] = q + 2; fan[q * 3 + 2] = q + 1; }
            }
            disc.vertices = rim; disc.uv = at; disc.triangles = fan;
            disc.RecalculateBounds();

            haloMat = glow != null ? new Material(glow) { hideFlags = HideFlags.DontSave } : null;
            poolMat = glow != null ? new Material(glow) { hideFlags = HideFlags.DontSave } : null;
            if (haloMat == null)
            {
                // no glow material was baked: lights only
                haloMat = poolMat = new Material(Shader.Find("Universal Render Pipeline/Unlit")) { hideFlags = HideFlags.DontSave };
            }
            lit = glow != null && ground != null && ground.isSupported;
            if (lit)
            {
                DestroyNow(poolMat);
                poolMat = new Material(ground) { hideFlags = HideFlags.DontSave };
                var pipe = UnityEngine.Rendering.GraphicsSettings.currentRenderPipeline as UnityEngine.Rendering.Universal.UniversalRenderPipelineAsset;
                bool twice = pipe != null && !pipe.supportsHDR;
                poolMat.SetFloat("_Passes", twice ? 2f : 1f);
                poolMat.SetShaderPassEnabled("SRPDefaultUnlit", twice);
            }
            int ng = Mathf.Max(1, maxGlows);
            halos = new Transform[ng]; pools = new Transform[ng];
            haloR = new MeshRenderer[ng]; poolR = new MeshRenderer[ng];
            poolShown = new float[ng]; poolNight = new float[ng]; poolLamp = new int[ng];
            poolTint = new MaterialPropertyBlock();
            for (int k = 0; k < ng; k++) { poolShown[k] = -1f; poolLamp[k] = -1; }
            for (int k = 0; k < ng; k++)
            {
                halos[k] = Quad("Halo", haloMat, out haloR[k]);
                pools[k] = Quad("Pool", poolMat, out poolR[k]);
                if (lit) pools[k].GetComponent<MeshFilter>().sharedMesh = disc;
                pools[k].rotation = Quaternion.Euler(90f, 0f, 0f);
                pools[k].localScale = new Vector3(19f, 19f, 19f);
                bool has = glow != null;
                haloR[k].enabled = false; poolR[k].enabled = false;
                if (!has) { haloR[k].gameObject.SetActive(false); poolR[k].gameObject.SetActive(false); }
            }
        }

        Transform Quad(string name, Material m, out MeshRenderer r)
        {
            var g = new GameObject(name) { hideFlags = HideFlags.DontSave };
            g.transform.SetParent(holder, false);
            g.AddComponent<MeshFilter>().sharedMesh = quad;
            r = g.AddComponent<MeshRenderer>();
            r.sharedMaterial = m;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
            return g.transform;
        }
    }
}
