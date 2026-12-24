using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// What the rider figure (RanchRider) needs from the horse it sits on: the seat and back bone, the gait speeds and
    /// the pace, turn and jump state. RanchHorse is the player's horses; Travelers.TravelerHorse is the horse of a
    /// traveler on the road (B790), which is not one of yours and so is not a RanchHorse.
    /// </summary>
    public interface IRiderMount
    {
        Transform transform { get; }
        string name { get; }
        Transform seat { get; }
        Transform backBone { get; }
        float riderLegSpread { get; }
        float[] gaitSpeeds { get; }
        float Speed { get; }
        int Gait { get; }
        bool Jumping { get; }
        bool Airborne { get; }
        bool Pivoting { get; }
        float Steering { get; }
        T[] GetComponentsInChildren<T>(bool includeInactive);
    }
}
