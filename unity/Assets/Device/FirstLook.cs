using System;
using System.Diagnostics;
using UnityEngine;
using UnityEngine.Rendering;

namespace DeviceFit
{
    /// <summary>
    /// The first look round a place happens behind the loading card (B2042; user, Jan 1, 2027: "Was unplayable for 30 secs or
    /// so then settled down", with one drawing stall of 3.5 seconds on the Memory page). The first time the graphics chip
    /// meets a kind of surface, its driver builds the program for it, and pictures, meshes and grass are handed to the chip,
    /// while the game stands still. That used to happen in play, each time you turned or the device went over to Cooler.
    /// Now the view is drawn all the way round while the card (Ranch.LoadCard) is still up, and, once a play, in the other
    /// of the two looks too (full and Cooler), so a change of look in play finds its programs ready.
    /// The same on iPhone, iPad, Android and a PC (a PC has one look).
    /// </summary>
    public static class FirstLook
    {
        static bool wanted, drawing, hooked, otherDone, switched, turned;
        static float waitUntil;
        static int looks, turns, shot, lastShot, idle, settle;
        static Quaternion was;
        static long began;

        // For the Memory page.
        static int pictures;
        static double totalMs, longestMs;

        /// <summary>True while there is still something to draw behind the card.</summary>
        public static bool Busy => wanted;
        /// <summary>True while the other look is being drawn: HeatGuard leaves the picture's settings alone.</summary>
        public static bool Switched => switched;

        /// <summary>The place is ready: draw it all round before the card goes.</summary>
        public static void Want()
        {
            if (wanted) return;
            wanted = true; drawing = false; settle = 0;
            waitUntil = Time.unscaledTime + (otherDone ? 1.2f : 3f);
        }

        /// <summary>Once a frame while the card is up (Ranch.LoadCard).</summary>
        public static void Step()
        {
            if (!wanted) return;
            if (!drawing)
            {
                // A few frames for the move itself, then the buildings near you, as long as they do not take too long.
                if (++settle < 3 || (Ranch.RanchMemory.Arriving && Time.unscaledTime < waitUntil)) return;
                var cam = Camera.main;
                if (cam == null || !cam.isActiveAndEnabled) { if (Time.unscaledTime >= waitUntil) Stop(); return; }
                if (!hooked)
                {
                    RenderPipelineManager.beginCameraRendering += Turn;
                    RenderPipelineManager.endCameraRendering += TurnBack;
                    hooked = true;
                }
                float across = Camera.VerticalToHorizontalFieldOfView(cam.fieldOfView, cam.aspect);
                turns = Mathf.Clamp(Mathf.CeilToInt(360f / Mathf.Max(1f, across)), 4, 8);
                bool other = !otherDone && HeatGuard.HasOtherLook;
                otherDone = true;
                looks = other ? 2 : 1;
                if (other) { switched = true; HeatGuard.DrawOtherLook(); }
                shot = lastShot = idle = 0;
                drawing = true;
                return;
            }
            // The camera went away (the creator, the opening story): nothing more to draw.
            if (shot == lastShot) { if (++idle > 5) { Stop(); return; } }
            else { idle = 0; lastShot = shot; }
            if (shot < turns) return;
            if (--looks <= 0) { Stop(); return; }
            shot = lastShot = 0;
            if (switched) { switched = false; HeatGuard.DrawOwnLook(); }
        }

        /// <summary>Done, or out of time: the picture has its own settings again.</summary>
        public static void Stop()
        {
            wanted = drawing = false;
            if (switched) { switched = false; HeatGuard.DrawOwnLook(); }
            if (!hooked) return;
            RenderPipelineManager.beginCameraRendering -= Turn;
            RenderPipelineManager.endCameraRendering -= TurnBack;
            hooked = false;
        }

        // The camera is turned only while it draws and is put back at once, so no script ever sees it turned.
        static void Turn(ScriptableRenderContext context, Camera cam)
        {
            if (!drawing || shot >= turns || turned || cam != Camera.main) return;
            began = Stopwatch.GetTimestamp();
            was = cam.transform.rotation;
            // The last turn is the whole way round: the view you will have when the card goes.
            cam.transform.rotation = Quaternion.Euler(0f, 360f * (shot + 1) / turns, 0f) * was;
            turned = true;
        }

        static void TurnBack(ScriptableRenderContext context, Camera cam)
        {
            if (!turned || cam != Camera.main) return;
            turned = false;
            cam.transform.rotation = was;
            shot++;
            double ms = (Stopwatch.GetTimestamp() - began) * 1000.0 / Stopwatch.Frequency;
            pictures++; totalMs += ms; longestMs = Math.Max(longestMs, ms);
        }

        /// <summary>For the Memory page: what was drawn ahead, and how long the game stood still for it behind the card.</summary>
        public static string Report => pictures == 0 ? "" :
            $"{pictures} pictures in {totalMs / 1000.0:0.0} s behind the loading card (longest {longestMs:0} ms)";
    }
}
