using System;
using System.Reflection;
using System.Reflection.Emit;
using UnityEngine;

namespace System.Runtime.CompilerServices
{
    /// <summary>Lets the emitted screen stand-in below derive from Unity's internal ScreenShimBase (Mono honors it).</summary>
    [AttributeUsage(AttributeTargets.Assembly, AllowMultiple = true)]
    public class IgnoresAccessChecksToAttribute : Attribute
    {
        public IgnoresAccessChecksToAttribute(string assemblyName) { AssemblyName = assemblyName; }
        public string AssemblyName { get; }
    }
}

namespace HorseChapter.UiLook.EditorTools
{
    /// <summary>
    /// Makes Screen.width, height, safeArea and dpi report a phone or tablet in the editor (B703), the way Unity's
    /// Device Simulator does: a subclass of the internal UnityEngine.ScreenShimBase put on ShimManager. The subclass
    /// is emitted at run time because the base class is internal. The HUD lays itself out from Screen.*, so this is
    /// what makes the HUD stills show the real layout of each device.
    /// </summary>
    public static class ScreenOverride
    {
        public static int W = 640, H = 480;
        public static float Dpi = 460f;
        public static Rect Safe = new Rect(0, 0, 640, 480);

        public static int GetW() => W;
        public static int GetH() => H;
        public static float GetDpi() => Dpi;
        public static Rect GetSafe() => Safe;

        static Type shimType;
        static object active;
        static MethodInfo use, remove;

        /// <summary>Starts reporting this screen; returns false (and changes nothing) where the shim can't be made.</summary>
        public static bool Begin(int w, int h, float dpi, Rect safe)
        {
            W = w; H = h; Dpi = dpi; Safe = safe;
            try
            {
                if (shimType == null) shimType = Emit();
                var asm = typeof(Screen).Assembly;
                var mgr = asm.GetType("UnityEngine.ShimManager");
                var bas = asm.GetType("UnityEngine.ScreenShimBase");
                use = mgr.GetMethod("UseShim", BindingFlags.Static | BindingFlags.NonPublic | BindingFlags.Public, null, new[] { bas }, null);
                remove = mgr.GetMethod("RemoveShim", BindingFlags.Static | BindingFlags.NonPublic | BindingFlags.Public, null, new[] { bas }, null);
                active = System.Runtime.Serialization.FormatterServices.GetUninitializedObject(shimType);
                use.Invoke(null, new[] { active });
                if (Screen.width == w && Screen.height == h) return true;
                // Screen.width and height come straight from the editor's screen manager, which follows the main
                // play mode (Game) view. Open a Game view and give it this size, as the editor itself does.
                return GameViewSize(w, h);
            }
            catch (Exception e)
            {
                Debug.LogWarning("[HUD] screen override failed: " + (e.InnerException ?? e).Message);
                return false;
            }
        }

        static UnityEditor.EditorWindow gameView;

        static bool GameViewSize(int w, int h)
        {
            const BindingFlags any = BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic;
            try
            {
                var gvType = typeof(UnityEditor.Editor).Assembly.GetType("UnityEditor.GameView");
                if (gameView == null)
                {
                    gameView = UnityEditor.EditorWindow.GetWindow(gvType, false, "HUD still", false);
                    Debug.Log($"[HUD] game view {(gameView != null ? "opened" : "missing")}: Screen {Screen.width}x{Screen.height}");
                }
                if (gameView == null) return false;
                var size = new Vector2(w, h);
                var target = gvType.GetProperty("targetSize", any) ?? gvType.BaseType.GetProperty("targetSize", any);
                target?.SetValue(gameView, size);
                Debug.Log($"[HUD] game view targetSize {(target != null ? "set" : "no property")}: Screen {Screen.width}x{Screen.height}");
                if (Screen.width == w && Screen.height == h) return true;
                var main = typeof(UnityEditor.EditorWindow).GetMethod("SetMainPlayModeViewSize", any);
                main?.Invoke(gameView, new object[] { size });
                Debug.Log($"[HUD] SetMainPlayModeViewSize {(main != null ? "called" : "missing")}: Screen {Screen.width}x{Screen.height}");
                if (Screen.width == w && Screen.height == h) return true;
                var view = typeof(UnityEditor.EditorWindow).GetMethod("SetPlayModeViewSize", any);
                view?.Invoke(gameView, new object[] { size });
                Debug.Log($"[HUD] SetPlayModeViewSize {(view != null ? "called" : "missing")}: Screen {Screen.width}x{Screen.height}");
                return Screen.width == w && Screen.height == h;
            }
            catch (Exception e)
            {
                Debug.Log("[HUD] game view size: " + (e.InnerException ?? e).Message);
                return false;
            }
        }

        /// <summary>Closes the Game view opened for the stills (call once, after the last still).</summary>
        public static void Close()
        {
            try { if (gameView != null) gameView.Close(); } catch (Exception e) { Debug.Log("[HUD] game view close: " + e.Message); }
            gameView = null;
        }

        public static void End()
        {
            try { if (active != null) remove.Invoke(null, new[] { active }); }
            catch (Exception e) { Debug.LogWarning("[HUD] screen override end: " + e.Message); }
            active = null;
        }

        static Type Emit()
        {
            var bas = typeof(Screen).Assembly.GetType("UnityEngine.ScreenShimBase");
            var an = new AssemblyName("HudScreenShim");
            var ab = AssemblyBuilder.DefineDynamicAssembly(an, AssemblyBuilderAccess.Run);
            ab.SetCustomAttribute(new CustomAttributeBuilder(
                typeof(System.Runtime.CompilerServices.IgnoresAccessChecksToAttribute).GetConstructor(new[] { typeof(string) }),
                new object[] { bas.Assembly.GetName().Name }));
            var mb = ab.DefineDynamicModule("HudScreenShim");
            var tb = mb.DefineType("HudScreenShim", TypeAttributes.Public | TypeAttributes.Class, bas);
            Override(tb, bas, "width", typeof(int), nameof(GetW));
            Override(tb, bas, "height", typeof(int), nameof(GetH));
            Override(tb, bas, "dpi", typeof(float), nameof(GetDpi));
            Override(tb, bas, "safeArea", typeof(Rect), nameof(GetSafe));
            return tb.CreateType();     // made without running a constructor (the base one is out of reach; it sets nothing)
        }

        static void Override(TypeBuilder tb, Type bas, string prop, Type t, string source)
        {
            var baseGet = bas.GetProperty(prop, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic).GetGetMethod(true);
            var m = tb.DefineMethod("get_" + prop, MethodAttributes.Public | MethodAttributes.Virtual | MethodAttributes.HideBySig | MethodAttributes.SpecialName, t, Type.EmptyTypes);
            var il = m.GetILGenerator();
            il.Emit(OpCodes.Call, typeof(ScreenOverride).GetMethod(source));
            il.Emit(OpCodes.Ret);
            tb.DefineMethodOverride(m, baseGet);
        }
    }
}
