import AVFoundation
import Foundation

/// Locale ambient beds + interact SFX (P22). Named procedural bed library by hub.
enum LocaleAudio {
    private static var player: AVAudioPlayer?
    private static var sfxPlayer: AVAudioPlayer?
    private static var lastPlace: WorldPlace?
    private static var lastBedId: String?

    /// Stable bed IDs matching web locale beds.
    static func bedId(for place: WorldPlace) -> String {
        switch place {
        case .beach: return "bed_shore_surf"
        case .forest: return "bed_forest_canopy"
        case .orchard: return "bed_orchard_breeze"
        case .townPlaza: return "bed_town_plaza"
        case .maryTreats, .garyTack, .rayBoutique, .markEquipment, .frankGarden:
            return "bed_shop_chime"
        case .rosaHorses, .juanBreeding: return "bed_stable_yard"
        case .jumpArena, .dressageArena, .barrelArena, .raceTrack: return "bed_arena_pulse"
        case .wildMeadow: return "bed_meadow_hum"
        case .pasture, .lawn: return "bed_pasture_soft"
        case .gardenPlots: return "bed_garden_earth"
        case .house: return "bed_home_quiet"
        case .barn, .washRack: return "bed_barn_wood"
        case .well: return "bed_well_drip"
        }
    }

    static func setBed(for place: WorldPlace?) {
        guard place != lastPlace else { return }
        lastPlace = place
        stop()
        guard let place else {
            lastBedId = nil
            return
        }
        let id = bedId(for: place)
        lastBedId = id
        let profile = bedProfile(id: id)
        try? AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
        if let data = toneWAV(profile: profile, seconds: 3.2, volume: 0.07) {
            player = try? AVAudioPlayer(data: data)
            player?.numberOfLoops = -1
            player?.volume = 0.14
            player?.play()
        }
    }

    static func playInteract(_ kind: SFX = .tap) {
        let profile: BedProfile
        switch kind {
        case .tap:
            profile = BedProfile(fundamentals: [660, 880], noise: 0.02, pulseHz: 0, seconds: 0.12, volume: 0.18)
        case .clear:
            profile = BedProfile(fundamentals: [523, 784, 1046], noise: 0.01, pulseHz: 0, seconds: 0.22, volume: 0.2)
        case .fault:
            profile = BedProfile(fundamentals: [140, 110], noise: 0.08, pulseHz: 0, seconds: 0.28, volume: 0.22)
        case .pickup:
            profile = BedProfile(fundamentals: [440, 660, 880], noise: 0.01, pulseHz: 0, seconds: 0.16, volume: 0.16)
        }
        guard let data = toneWAV(profile: profile, seconds: profile.seconds, volume: profile.volume) else { return }
        sfxPlayer = try? AVAudioPlayer(data: data)
        sfxPlayer?.numberOfLoops = 0
        sfxPlayer?.volume = 0.35
        sfxPlayer?.play()
    }

    enum SFX { case tap, clear, fault, pickup }

    static func stop() {
        player?.stop()
        player = nil
    }

    private struct BedProfile {
        let fundamentals: [Double]
        let noise: Double
        let pulseHz: Double
        var seconds: Double = 3.2
        var volume: Double = 0.07
    }

    private static func bedProfile(id: String) -> BedProfile {
        switch id {
        case "bed_shore_surf":
            return BedProfile(fundamentals: [180, 220, 330], noise: 0.22, pulseHz: 0.15)
        case "bed_forest_canopy":
            return BedProfile(fundamentals: [160, 196, 240], noise: 0.12, pulseHz: 0.08)
        case "bed_orchard_breeze":
            return BedProfile(fundamentals: [174, 208, 262], noise: 0.10, pulseHz: 0.09)
        case "bed_town_plaza":
            return BedProfile(fundamentals: [196, 247, 294], noise: 0.05, pulseHz: 0.25)
        case "bed_shop_chime":
            return BedProfile(fundamentals: [262, 330, 392], noise: 0.03, pulseHz: 0.3)
        case "bed_stable_yard":
            return BedProfile(fundamentals: [185, 220, 277], noise: 0.06, pulseHz: 0.14)
        case "bed_arena_pulse":
            return BedProfile(fundamentals: [220, 277, 330], noise: 0.04, pulseHz: 0.4)
        case "bed_meadow_hum":
            return BedProfile(fundamentals: [174, 220], noise: 0.08, pulseHz: 0.1)
        case "bed_pasture_soft":
            return BedProfile(fundamentals: [165, 196, 233], noise: 0.07, pulseHz: 0.09)
        case "bed_garden_earth":
            return BedProfile(fundamentals: [146, 174, 196], noise: 0.05, pulseHz: 0.11)
        case "bed_home_quiet":
            return BedProfile(fundamentals: [146, 196, 233], noise: 0.02, pulseHz: 0.08)
        case "bed_barn_wood":
            return BedProfile(fundamentals: [130, 165, 196], noise: 0.04, pulseHz: 0.1)
        case "bed_well_drip":
            return BedProfile(fundamentals: [220, 247], noise: 0.06, pulseHz: 0.35)
        default:
            return BedProfile(fundamentals: [174, 220], noise: 0.06, pulseHz: 0.1)
        }
    }

    private static func toneWAV(profile: BedProfile, seconds: Double, volume: Double) -> Data? {
        let sampleRate = 22050.0
        let n = Int(sampleRate * seconds)
        var pcm = Data(capacity: n * 2)
        var rng: UInt64 = 0xC0FFEE &+ UInt64(profile.fundamentals.first ?? 0)
        for i in 0..<n {
            let t = Double(i) / sampleRate
            let env = min(1, t * 8) * min(1, (seconds - t) * 8)
            var s = 0.0
            for (idx, f) in profile.fundamentals.enumerated() {
                let amp = 0.45 / Double(idx + 1)
                s += sin(2 * .pi * f * t) * amp
            }
            let pulse = profile.pulseHz > 0
                ? (0.85 + 0.15 * sin(2 * .pi * profile.pulseHz * t))
                : 1.0
            rng = rng &* 6364136223846793005 &+ 1
            let noise = (Double(rng % 1000) / 1000.0 - 0.5) * profile.noise
            s = (s * pulse + noise) * env * volume
            var sample = Int16(max(-1, min(1, s)) * Double(Int16.max)).littleEndian
            withUnsafeBytes(of: &sample) { pcm.append(contentsOf: $0) }
        }
        var data = Data()
        func appendU32(_ v: UInt32) {
            var le = v.littleEndian
            withUnsafeBytes(of: &le) { data.append(contentsOf: $0) }
        }
        func appendU16(_ v: UInt16) {
            var le = v.littleEndian
            withUnsafeBytes(of: &le) { data.append(contentsOf: $0) }
        }
        let dataSize = UInt32(pcm.count)
        data.append(contentsOf: Array("RIFF".utf8))
        appendU32(36 + dataSize)
        data.append(contentsOf: Array("WAVEfmt ".utf8))
        appendU32(16)
        appendU16(1)
        appendU16(1)
        appendU32(UInt32(sampleRate))
        appendU32(UInt32(sampleRate) * 2)
        appendU16(2)
        appendU16(16)
        data.append(contentsOf: Array("data".utf8))
        appendU32(dataSize)
        data.append(pcm)
        return data
    }
}
