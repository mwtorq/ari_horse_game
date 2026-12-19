using System.Collections;
using System.Collections.Generic;
using UnityEngine;

namespace World
{
    /// <summary>
    /// Grows ground cover (the ranch's lawn tufts, tall grass and wildflowers) on world tiles as the player nears
    /// them, from each tile's own ground weights. Done at run time so the app does not carry grass data for
    /// 36 square kilometers. Tiles stay grown once visited.
    /// </summary>
    public class WorldGrass : MonoBehaviour
    {
        public GameObject[] prototypes;          // lawn, tall grass, wildflowers
        public Vector4[] sizes;                  // minW, maxW, minH, maxH per prototype
        public float reach = 180f;               // grow a tile when the camera is this close to its edge
        public int detailRes = 512;              // 1.17 m cells on a 600 m tile
        public float drawDistance = 80f;

        readonly HashSet<Terrain> grown = new HashSet<Terrain>();
        Terrain[] tiles;

        void Start()
        {
            tiles = GetComponentsInChildren<Terrain>();
            StartCoroutine(Watch());
        }

        IEnumerator Watch()
        {
            var wait = new WaitForSeconds(0.5f);
            while (true)
            {
                var cam = Camera.main;
                if (cam != null && prototypes != null && prototypes.Length > 0)
                {
                    Vector3 p = cam.transform.position;
                    foreach (var t in tiles)
                    {
                        if (t == null || grown.Contains(t)) continue;
                        Vector3 o = t.transform.position, s = t.terrainData.size;
                        float dx = Mathf.Max(o.x - p.x, 0f, p.x - (o.x + s.x));
                        float dz = Mathf.Max(o.z - p.z, 0f, p.z - (o.z + s.z));
                        if (dx * dx + dz * dz > reach * reach) continue;
                        Grow(t);
                        yield return null;            // one tile per frame
                    }
                }
                yield return wait;
            }
        }

        static float Weight(float[,,] a, int r, int c, int k) => k < 0 ? 0f : a[r, c, k];

        /// <summary>Remove grown cover again (the editor uses this after its screenshots).</summary>
        public static void Clear(Terrain t)
        {
            t.terrainData.detailPrototypes = new DetailPrototype[0];
            t.detailObjectDistance = 0f;
        }

        public void Grow(Terrain t)
        {
            grown.Add(t);
            var td = t.terrainData;
            int ar = td.alphamapResolution;
            var a = td.GetAlphamaps(0, 0, ar, ar);
            var layers = td.terrainLayers;
            int Find(string n)
            {
                for (int i = 0; i < layers.Length; i++)
                    if (layers[i] != null && layers[i].name == n) return i;
                return -1;
            }
            int grass = Find("grass"), meadow = Find("meadow"), field = Find("field"), forest = Find("forest"),
                path = Find("path"), sand = Find("sand"), beach = Find("beach"), rock = Find("rock"), snow = Find("snow");
            if (grass < 0 && meadow < 0 && field < 0) return;  // desert, snow, sea floor: nothing grows

            var protos = new DetailPrototype[prototypes.Length];
            for (int i = 0; i < prototypes.Length; i++)
            {
                Vector4 sz = sizes != null && i < sizes.Length ? sizes[i] : new Vector4(0.8f, 1.3f, 0.75f, 1.25f);
                protos[i] = new DetailPrototype
                {
                    prototype = prototypes[i],
                    usePrototypeMesh = true,
                    renderMode = DetailRenderMode.VertexLit,
                    useInstancing = true,
                    minWidth = sz.x, maxWidth = sz.y, minHeight = sz.z, maxHeight = sz.w,
                    noiseSpread = 0.4f,
                    healthyColor = Color.white,
                    dryColor = new Color(0.95f, 0.94f, 0.86f),
                };
            }
            td.SetDetailResolution(detailRes, 32);
            td.SetDetailScatterMode(DetailScatterMode.InstanceCountMode);
            td.detailPrototypes = protos;

            int n = detailRes;
            var lawn = new int[n, n];
            var tall = new int[n, n];
            var bloom = new int[n, n];
            for (int r = 0; r < n; r++)
            {
                int ri = Mathf.Min(ar - 1, r * ar / n);
                for (int c = 0; c < n; c++)
                {
                    int ci = Mathf.Min(ar - 1, c * ar / n);
                    float g = Weight(a, ri, ci, grass), m = Weight(a, ri, ci, meadow), f = Weight(a, ri, ci, field);
                    float bare = Weight(a, ri, ci, path) * 1.6f + Weight(a, ri, ci, sand) + Weight(a, ri, ci, beach) +
                                 Weight(a, ri, ci, rock) + Weight(a, ri, ci, snow) + Weight(a, ri, ci, forest) * 0.6f;
                    float green = Mathf.Clamp01((g + m + f * 0.25f) * (1f - Mathf.Clamp01(bare)));
                    uint h = (uint)(r * 73856093) ^ (uint)(c * 19349663) ^ (uint)(t.GetInstanceID() * 83492791);
                    h ^= h >> 13; h *= 0x5bd1e995; h ^= h >> 15;
                    float rnd = (h & 0xFFFF) / 65535f;
                    lawn[r, c] = Mathf.RoundToInt(green * (9f + 4f * rnd) * (g + m * 0.6f + 0.2f));
                    tall[r, c] = Mathf.RoundToInt(green * (m * 7f + f * 2f + g * 1.5f) * (0.6f + 0.8f * rnd));
                    bloom[r, c] = rnd > 0.82f ? Mathf.RoundToInt(green * m * 3f) : 0;
                }
            }
            td.SetDetailLayer(0, 0, 0, lawn);
            if (prototypes.Length > 1) td.SetDetailLayer(0, 0, 1, tall);
            if (prototypes.Length > 2) td.SetDetailLayer(0, 0, 2, bloom);
            t.detailObjectDistance = drawDistance;
            t.detailObjectDensity = 1f;
        }
    }
}
