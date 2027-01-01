using System.Collections.Generic;
using UnityEngine;

namespace People
{
    /// <summary>
    /// Living faces for the merfolk: they blink every few seconds, look calm on their own, and smile when they come
    /// over to the player. Drives the Face_EyesClosed and Face_Smile shapes that Tools/people/build_merfolk.py puts on
    /// the skin, brows and lashes. Nothing runs far from the camera, where a face is only a few pixels.
    /// </summary>
    public class MerFace : MonoBehaviour
    {
        public float activeDistance = 25f;
        [Range(0f, 100f)] public float calmSmile = 35f, meetingSmile = 85f;
        public Vector2 blinkEvery = new Vector2(2f, 6f);
        public float blinkSeconds = 0.18f;

        struct Shape { public SkinnedMeshRenderer mesh; public int smile, closed; }
        readonly List<Shape> shapes = new List<Shape>();
        MerWander wander;
        float smile, untilBlink;

        void Awake()
        {
            wander = GetComponent<MerWander>();
            FindShapes();
            untilBlink = Random.Range(0f, blinkEvery.y);
            smile = calmSmile;
            Pose(smile, 0f);
        }

        /// <summary>Sets the calm look on a prefab being built, so it is there before the first frame and in the editor's
        /// stills, which showed a bare, stern face (build 3748).</summary>
        public void Rest() { FindShapes(); Pose(calmSmile, 0f); }

        void FindShapes()
        {
            shapes.Clear();
            foreach (var r in GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (r.sharedMesh == null) continue;
                int s = r.sharedMesh.GetBlendShapeIndex("Face_Smile"), c = r.sharedMesh.GetBlendShapeIndex("Face_EyesClosed");
                if (s >= 0 || c >= 0) shapes.Add(new Shape { mesh = r, smile = s, closed = c });
            }
        }

        float nearCheckAt;
        bool farFromCamera = true;

        void Update()
        {
            if (shapes.Count == 0) return;
            if (Time.time >= nearCheckAt)                       // twice a second is plenty for "is the camera near"
            {
                nearCheckAt = Time.time + 0.4f + (GetInstanceID() & 7) * 0.02f;
                var cam = Camera.main;
                farFromCamera = cam == null || (cam.transform.position - transform.position).sqrMagnitude > activeDistance * activeDistance;
            }
            if (farFromCamera) return;
            smile = Mathf.MoveTowards(smile, wander != null && wander.Meeting ? meetingSmile : calmSmile, 90f * Time.deltaTime);
            untilBlink -= Time.deltaTime;
            float closed = 0f;
            if (untilBlink <= 0f)
            {
                float t = -untilBlink / blinkSeconds;      // 0 when the lids start down, 1 when they are open again
                if (t >= 1f) untilBlink = Random.Range(blinkEvery.x, blinkEvery.y);
                else closed = 100f * Mathf.Sin(t * Mathf.PI);
            }
            Pose(smile, closed);
        }

        /// <summary>Sets the face, both 0 to 100. The smile narrows the eyes a little, so it gives way to a blink.</summary>
        public void Pose(float smileWeight, float closedWeight)
        {
            foreach (var s in shapes)
            {
                if (s.mesh == null) continue;
                if (s.smile >= 0) s.mesh.SetBlendShapeWeight(s.smile, smileWeight * (1f - 0.3f * closedWeight / 100f));
                if (s.closed >= 0) s.mesh.SetBlendShapeWeight(s.closed, closedWeight);
            }
        }
    }
}
