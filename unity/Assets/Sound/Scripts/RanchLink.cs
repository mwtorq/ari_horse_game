using System;
using System.Reflection;
using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// Reads game state (gait, speed, riding, hunger...) from the ranch scripts by member name, so the sound code
    /// compiles and runs whether or not those scripts are in the build, and needs no edits to them. Members that
    /// are missing read as their default value.
    /// </summary>
    public sealed class Member
    {
        readonly object target;
        readonly PropertyInfo prop;
        readonly FieldInfo field;
        const BindingFlags Any = BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic;

        public Member(object target, string name)
        {
            this.target = target;
            if (target == null) return;
            var t = target.GetType();
            prop = t.GetProperty(name, Any);
            if (prop == null) field = t.GetField(name, Any);
        }

        public bool Exists => prop != null || field != null;

        public object Get()
        {
            if (target == null || (target is UnityEngine.Object o && o == null)) return null;
            if (prop != null) return prop.GetValue(target);
            if (field != null) return field.GetValue(target);
            return null;
        }

        public float Float(float fallback = 0f)
        {
            var v = Get();
            if (v is float f) return f;
            if (v is int i) return i;
            if (v is double d) return (float)d;
            return fallback;
        }

        public int Int(int fallback = 0)
        {
            var v = Get();
            if (v is int i) return i;
            if (v is Enum) return Convert.ToInt32(v);
            if (v is float f) return Mathf.RoundToInt(f);
            return fallback;
        }

        public bool Bool(bool fallback = false) => Get() is bool b ? b : fallback;

        public T Obj<T>() where T : class
        {
            var v = Get() as T;
            if (v is UnityEngine.Object o && o == null) return null;
            return v;
        }
    }

    /// <summary>The parts of a ranch horse the sound code listens to.</summary>
    public sealed class HorseLink
    {
        public readonly MonoBehaviour Horse;
        public readonly Member Gait, Speed, Ridden, Airborne, Grazing, Model, Needs;
        Member hunger, thirst, coat;
        object needsObj;

        public HorseLink(MonoBehaviour horse)
        {
            Horse = horse;
            Gait = new Member(horse, "Gait");
            Speed = new Member(horse, "Speed");
            Ridden = new Member(horse, "Ridden");
            Airborne = new Member(horse, "Airborne");
            Grazing = new Member(horse, "grazing");
            Model = new Member(horse, "model");
            Needs = new Member(horse, "Needs");
        }

        /// <summary>0 halt, 1 walk, 2 trot, 3 canter, 4 gallop.</summary>
        public int GaitIndex => Mathf.Clamp(Gait.Int(), 0, 4);

        public float Hunger => NeedsMember(ref hunger, "hunger").Float(-1f);
        public float Thirst => NeedsMember(ref thirst, "thirst").Float(-1f);
        public float Coat => NeedsMember(ref coat, "coat").Float(-1f);

        Member NeedsMember(ref Member m, string name)
        {
            var n = Needs.Get();
            if (n != needsObj) { needsObj = n; hunger = thirst = coat = null; }
            if (m == null) m = new Member(n, name);
            return m;
        }
    }

    /// <summary>The parts of the walking player the sound code listens to.</summary>
    public sealed class PlayerLink
    {
        public readonly MonoBehaviour Player;
        public readonly Member Mount, CarryingHay;
        public PlayerLink(MonoBehaviour player)
        {
            Player = player;
            Mount = new Member(player, "mount");
            CarryingHay = new Member(player, "carryingHay");
        }
        public bool Riding => Mount.Obj<UnityEngine.Object>() != null;
    }
}
