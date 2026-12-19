using System;
using System.Linq;
using System.Reflection;

namespace Ranch
{
    /// <summary>The world map screen belongs to the world code (World.WorldMap: static IsOpen, Toggle). This
    /// reaches it by name, so the ranch still builds without the world, and the HUD shows a Map button only
    /// when the map exists.</summary>
    public static class RanchMap
    {
        static bool looked;
        static PropertyInfo isOpenProp;
        static FieldInfo isOpenField;
        static MethodInfo toggle;

        static void Look()
        {
            if (looked) return;
            looked = true;
            Type t = AppDomain.CurrentDomain.GetAssemblies().Select(a => a.GetType("World.WorldMap")).FirstOrDefault(x => x != null);
            if (t == null) return;
            const BindingFlags f = BindingFlags.Public | BindingFlags.Static;
            isOpenProp = t.GetProperty("IsOpen", f);
            isOpenField = t.GetField("IsOpen", f);
            toggle = t.GetMethod("Toggle", f, null, Type.EmptyTypes, null);
        }

        public static bool Available { get { Look(); return toggle != null; } }

        public static bool IsOpen
        {
            get
            {
                Look();
                try
                {
                    if (isOpenProp != null) return (bool)isOpenProp.GetValue(null);
                    if (isOpenField != null) return (bool)isOpenField.GetValue(null);
                }
                catch (Exception) { }
                return false;
            }
        }

        public static void Toggle()
        {
            Look();
            try { toggle?.Invoke(null, null); } catch (Exception) { }
        }
    }
}
