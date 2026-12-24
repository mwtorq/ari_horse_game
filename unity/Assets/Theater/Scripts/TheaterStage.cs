using UnityEngine;

namespace Theater
{
    /// <summary>
    /// The Grand Theater's hall (B731), put in the scene by Theater.EditorTools.TheaterBuild under the theater in
    /// the city: everything <see cref="GrandTheater"/> needs to run a show. The hall lies below the street and is
    /// reached through the front door (a World.WorldPortal); the stage door takes you back out.
    /// </summary>
    public class TheaterStage : MonoBehaviour
    {
        /// <summary>Just inside the stage door, where you arrive, and where the door back out is.</summary>
        public Transform arrive, exit;
        /// <summary>The stage manager's spot behind the desk, and the stage manager.</summary>
        public Transform manager;
        public GameObject managerPerson;
        /// <summary>Upstage center, where an act starts, facing the house.</summary>
        public Transform start;
        /// <summary>The five brass marks: 0 center, 1 front left, 2 front right, 3 back left, 4 back right (as seen by
        /// the audience is not promised: marks are named by number on the cue cards and lit while cued).</summary>
        public Transform[] marks = new Transform[0];
        /// <summary>The three backstage box stalls where the horse van leaves your horses.</summary>
        public Transform[] stalls = new Transform[0];
        /// <summary>Seated audience, a quarter of the house each (shown by fame).</summary>
        public GameObject[] audience = new GameObject[0];
        /// <summary>Trick riding's flower hoop (a jump), shown only during that act.</summary>
        public GameObject hoop;
        /// <summary>Glowing rings over the marks, lit while a cue asks for one.</summary>
        public GameObject[] markGlows = new GameObject[0];
        /// <summary>The follow spot on the balcony rail, and the stage and house lights.</summary>
        public Light spot;
        public Light[] stageLights = new Light[0], houseLights = new Light[0];
        /// <summary>Every renderer and light of the hall: off while the player is far away.</summary>
        public Renderer[] renderers = new Renderer[0];
        public Light[] lights = new Light[0];
        /// <summary>The hall's box in world space (to tell when the player is inside).</summary>
        public Vector3 boxCenter, boxSize;
        /// <summary>The street in front of the theater's doors (where the stage door lets you out).</summary>
        public Vector3 street;
        public float streetYaw;

        public bool Inside(Vector3 p)
        {
            Vector3 d = p - boxCenter;
            return Mathf.Abs(d.x) < boxSize.x * 0.5f && Mathf.Abs(d.y) < boxSize.y * 0.5f && Mathf.Abs(d.z) < boxSize.z * 0.5f;
        }

        /// <summary>True on the stage itself (the playing area between the wings, in front of the backdrop).</summary>
        public bool OnStage(Vector3 p)
        {
            if (marks.Length == 0 || marks[0] == null) return false;
            Vector3 l = marks[0].InverseTransformPoint(p);
            return Mathf.Abs(l.x) < 12f && Mathf.Abs(l.z) < 10.5f && Mathf.Abs(l.y) < 3f;
        }

        /// <summary>The hall's own fill light: warm and the same at any hour, since no daylight reaches under the street.
        /// The clock sets the sky's light every frame, so this is put back each frame while inside.</summary>
        public static void LightInside()
        {
            RenderSettings.ambientSkyColor = new Color(0.40f, 0.37f, 0.33f);
            RenderSettings.ambientEquatorColor = new Color(0.34f, 0.30f, 0.26f);
            RenderSettings.ambientGroundColor = new Color(0.20f, 0.17f, 0.14f);
        }
    }
}
