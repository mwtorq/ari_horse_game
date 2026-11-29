import Foundation

/// CI / `-StartScene` readiness flag written under the app's Caches directory so
/// `sim-screenshots.sh` can wait for a real rendered frame instead of a fixed sleep.
enum SimReadyMarker {
    private static let filePrefix = "sim-ready-"
    private static let densifyDonePrefix = "sim-densify-done-"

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

    /// Written when Soft/washer densify streaming finishes (or densify is off).
    static func markDensifyDone(_ scene: String = "any") {
        let name = densifyDonePrefix + scene.lowercased()
        guard let dir = cachesURL else { return }
        let url = dir.appendingPathComponent(name)
        let payload = "densify-done \(scene) \(Date().timeIntervalSince1970)\n"
        try? payload.write(to: url, atomically: true, encoding: .utf8)
        // Also write a scene-agnostic marker for scripts that wait on any densify idle.
        let anyURL = dir.appendingPathComponent(densifyDonePrefix + "any")
        try? payload.write(to: anyURL, atomically: true, encoding: .utf8)
        NSLog("[sim-ready] densify done %@", name)
    }

    static func clearAll() {
        guard let dir = cachesURL else { return }
        let fm = FileManager.default
        guard let files = try? fm.contentsOfDirectory(atPath: dir.path) else { return }
        for f in files where f.hasPrefix(filePrefix) || f.hasPrefix(densifyDonePrefix) {
            try? fm.removeItem(at: dir.appendingPathComponent(f))
        }
    }
}
