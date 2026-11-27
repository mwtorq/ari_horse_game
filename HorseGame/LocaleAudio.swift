import AVFoundation
import Foundation

/// Locale ambient beds (P22). Procedural multi-tone beds by hub — stand-in for authored beds.
enum LocaleAudio {
    private static var player: AVAudioPlayer?
    private static var lastPlace: WorldPlace?

    static func setBed(for place: WorldPlace?) {
        guard place != lastPlace else { return }
        lastPlace = place
        stop()
        guard let place else { return }
        let profile = bedProfile(for: place)
        try? AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
        if let data = toneWAV(profile: profile, seconds: 3.2, volume: 0.07) {
            player = try? AVAudioPlayer(data: data)
            player?.numberOfLoops = -1
            player?.volume = 0.14
            player?.play()
        }
    }

    static func stop() {
        player?.stop()
        player = nil
    }

    private struct BedProfile {
        let fundamentals: [Double]
        let noise: Double
        let pulseHz: Double
    }

    private static func bedProfile(for place: WorldPlace) -> BedProfile {
        switch place {
        case .beach:
            return BedProfile(fundamentals: [180, 220, 330], noise: 0.22, pulseHz: 0.15)
        case .forest, .orchard:
            return BedProfile(fundamentals: [160, 196, 240], noise: 0.12, pulseHz: 0.08)
        case .townPlaza, .maryTreats, .garyTack, .rayBoutique, .markEquipment, .frankGarden, .rosaHorses, .juanBreeding:
            return BedProfile(fundamentals: [196, 247, 294], noise: 0.05, pulseHz: 0.25)
        case .jumpArena, .dressageArena, .barrelArena, .raceTrack:
            return BedProfile(fundamentals: [220, 277, 330], noise: 0.04, pulseHz: 0.4)
        case .wildMeadow, .pasture, .lawn, .gardenPlots:
            return BedProfile(fundamentals: [174, 220], noise: 0.08, pulseHz: 0.1)
        case .house, .barn, .washRack, .well:
            return BedProfile(fundamentals: [146, 196, 233], noise: 0.03, pulseHz: 0.12)
        }
    }

    private static func toneWAV(profile: BedProfile, seconds: Double, volume: Double) -> Data? {
        let sampleRate = 22050.0
        let n = Int(sampleRate * seconds)
        var pcm = Data(capacity: n * 2)
        var rng: UInt64 = 0xC0FFEE
        for i in 0..<n {
            let t = Double(i) / sampleRate
            let env = min(1, t * 1.5) * min(1, (seconds - t) * 1.5)
            var s = 0.0
            for (idx, f) in profile.fundamentals.enumerated() {
                let amp = 0.45 / Double(idx + 1)
                s += sin(2 * .pi * f * t) * amp
            }
            let pulse = 0.85 + 0.15 * sin(2 * .pi * profile.pulseHz * t)
            // Soft deterministic noise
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
