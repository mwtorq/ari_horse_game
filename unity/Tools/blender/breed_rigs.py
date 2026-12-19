"""Bone names of the two horse rigs, by role. Shared by the breed preview and the markings painter."""
RIGS = {
 "AkhalTekeHorse": {
  "roles": {"neck_base": "DEF-neck_01", "neck_mid": "DEF-neck_03", "head": "DEF-head_46", "tail": "DEF-tail_01",
            "tail_hair": "DEF-tail_hair_01", "fore": "DEF-radius", "hind": "DEF-tibia"},
  "body": ("spine", "pelvis", "belly", "girth", "pectoral"), "neck": ("neck_",),
  "legs": ("humerus", "radius", "metacarpus", "fore_pastern", "femur", "tibia", "metatarsus", "hind_pastern", "elbow_helper"),
  "leg_parts": {"LF": ("radius.L", "metacarpus.L", "fore_pastern.L", "fore_hoof.L"), "RF": ("radius.R", "metacarpus.R", "fore_pastern.R", "fore_hoof.R"),
                "LH": ("tibia.L", "metatarsus.L", "hind_pastern.L", "hind_hoof.L"), "RH": ("tibia.R", "metatarsus.R", "hind_pastern.R", "hind_hoof.R")},
  "eyes": ("eye.L", "eye.R"), "nostrils": ("nostril_dilator.L", "nostril_dilator.R"),
  "head_parts": ("head", "muzzle", "nostril", "lip_upper", "brow"), "pelvis": "pelvis", "hoof_clear": 0.075,
 },
 "PaintHorse": {
  "roles": {"neck_base": "BN_Neck_00", "neck_mid": "BN_Neck_02", "head": "BN_Head_00", "tail": "BN_Tail_00",
            "tail_hair": "BN_Tail_02", "fore": "orearm", "hind": "Calf"},
  "body": ("Spine", "Pelvis", "Stomach", "Clavicle"), "neck": ("Neck",),
  "legs": ("UpperArm", "orearm", "Hand", "Thing", "Calf", "HorseLink", "Foot"),
  "leg_parts": {"LF": ("BN_l_Forearm", "BN_L_Hand", "BN_L_Toe_042"), "RF": ("BN_R_Forearm", "BN_R_Hand", "BN_R_Toe_047"),
                "LH": ("BN_L_Calf", "BN_L_HorseLink", "BN_L_Foot", "BN_L_Toe_2"), "RH": ("BN_R_Calf", "BN_R_HorseLink", "BN_R_Foot", "BN_R_Toe_2")},
  "eyes": ("L_Eye_017_016", "R_Eye_020_019"), "nostrils": ("L_Nose_031_030", "R_Nose_032_031"),
  "head_parts": ("Head", "UP_Lip", "Nose"), "pelvis": "Pelvis", "hoof_clear": 0.06,
 },
}
