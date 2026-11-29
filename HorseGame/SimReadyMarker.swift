import Foundation

/// CI / `-StartScene` readiness flag written under the app's Caches directory so
/// `sim-screenshots.sh` can wait for a real rendered frame instead of a fixed sleep.
enum SimReadyMarker {
    private static let filePrefix = "sim-ready-"

    private static var cachesURL: URL? {
        FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first
    }

    static func mark(_ scene: String) {
        let name = filePrefix + scene.lowercased()
        guard let dir = cachesURL else { return }
        let url = dir.appendingPathComponent(name)
        let payload = "ready \(scene) \(Date().timeIntervalSince1970)\n"
        try? payload.write(to: url, atomically: true, encoding: .utf8)
        NSLog("[sim-ready] marked %@", name)
    }

    static func clearAll() {
        guard let dir = cachesURL else { return }
        let fm = FileManager.default
        guard let files = try? fm.contentsOfDirectory(atPath: dir.path) else { return }
        for f in files where f.hasPrefix(filePrefix) {
            try? fm.removeItem(at: dir.appendingPathComponent(f))
        }
    }
}
