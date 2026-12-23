using UnityEngine;

namespace Training
{
    /// <summary>
    /// A place where a trainer gives paid lessons (backlog B501, B502): the training farm near town (jumping and
    /// dressage) and the small training tracks by the ranch (speed). Put in the scene by
    /// Training.EditorTools.TrainingBuild; <see cref="HorseTraining"/> offers the lessons when the player comes
    /// near with a horse.
    /// </summary>
    public class TrainerSpot : MonoBehaviour
    {
        /// <summary>The trainer's first name, as shown on the button.</summary>
        public string trainer = "June";
        /// <summary>What the place is called in messages: "the training farm", "the training track".</summary>
        public string place = "the training farm";
        /// <summary>Stats taught here (HorseTraining.Speed, Jumping, Turn, Obedience, Calm).</summary>
        public int[] lessons = { HorseTraining.Jumping, HorseTraining.Obedience };
        /// <summary>How near the player (or the horse under them) has to be, in meters.</summary>
        public float reach = 14f;
        /// <summary>The trainer standing here: shown only in working hours (HorseTraining.OpenHour to CloseHour).</summary>
        public GameObject person;
    }
}
