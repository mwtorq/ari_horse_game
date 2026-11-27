import AVFoundation
import Foundation

/// Locale ambient beds (P22). Soft procedural beds by hub — expands toward web audio beds.
enum LocaleAudio {
    private static var player: AVAudioPlayer?
    private static var lastPlace: WorldPlace?

    static func setBed(for place: WorldPlace?) {
        guard place != lastPlace else { return }
        lastPlace = place
        stop()
        guard let place else { return }
        let freq: Double
        switch place {
        case .beach: freq = 220
        case .forest, .orchard: freq = 196
        case .townPlaza, .maryTreats, .garyTack, .rayBoutique, .markEquipment, .frankGarden, .rosaHorses, .juanBreeding:
            freq = 262
        case .jumpArena, .dressageArena, .barrelArena, .raceTrack: freq = 294
        default: freq = 174
        }
        try? AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
        if let data = toneWAV(frequency: freq, seconds: 2.5, volume: 0.08) {
            player = try? AVAudioPlayer(data: data)
            player?.numberOfLoops = -1
            player?.volume = 0.12
            player?.play()
        }
    }

    static func stop() {
        player?.stop()
        player = nil
    }

    private static func toneWAV(frequency: Double, seconds: Double, volume: Double) -> Data? {
        let sampleRate = 22050.0
        let n = Int(sampleRate * seconds)
        var pcm = Data(capacity: n * 2)
        for i in 0..<n {
            let t = Double(i) / sampleRate
            let env = min(1, t * 2) * min(1, (seconds - t) * 2)
            let s = sin(2 * .pi * frequency * t) * 0.35 + sin(2 * .pi * frequency * 1.5 * t) * 0.15
            var sample = Int16(max(-1, min(1, s * env * volume)) * Double(Int16.max)).littleEndian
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
