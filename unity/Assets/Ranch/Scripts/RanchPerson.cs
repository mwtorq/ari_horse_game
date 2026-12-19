using UnityEngine;

namespace Ranch
{
    /// <summary>A person standing on the ranch: idles, or talks when paired with a neighbor.</summary>
    public class RanchPerson : MonoBehaviour
    {
        public bool talking;

        void Start()
        {
            var anim = GetComponent<Animator>();
            if (anim != null && talking) anim.SetBool("Talking", true);
        }
    }
}
