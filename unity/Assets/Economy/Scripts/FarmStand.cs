using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>The farm stand by the ranch gate (placed by Economy/Editor/EconomyBuild); its sign and goods.</summary>
    public class FarmStand : MonoBehaviour
    {
        public GameObject signOpen, signClosed, goods;

        public static FarmStand Instance { get; private set; }

        void Awake() { Instance = this; }
        void OnDestroy() { if (Instance == this) Instance = null; }

        public void Show(bool open, bool stocked)
        {
            if (signOpen != null && signOpen.activeSelf != open) signOpen.SetActive(open);
            if (signClosed != null && signClosed.activeSelf == open) signClosed.SetActive(!open);
            if (goods != null && goods.activeSelf != stocked) goods.SetActive(stocked);
        }
    }
}
