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

    /// Ranch soft+washer stream reached 100% — payload includes final tip/washer counts.
    static func markRanchStream100(tips: Int, washers: Int, seconds: Double) {
        guard let dir = cachesURL else { return }
        let line = String(
            format: "ranch stream 100%%: %d tips · %d washers (%.1fs)",
            tips, washers, seconds
        )
        let payload = line + "\n"
        try? payload.write(to: dir.appendingPathComponent("sim-densify-ranch-100.txt"), atomically: true, encoding: .utf8)
        // Keep generic done marker in sync for waiters.
        markDensifyDone("ranch")
        densifyLog(line)
    }

    static func clearAll() {
        guard let dir = cachesURL else { return }
        let fm = FileManager.default
        guard let files = try? fm.contentsOfDirectory(atPath: dir.path) else { return }
        for f in files where f.hasPrefix(filePrefix) || f.hasPrefix(densifyDonePrefix) || f.hasPrefix("sim-densify-ranch") || f.hasPrefix("sim-densify-progress") {
            try? fm.removeItem(at: dir.appendingPathComponent(f))
        }
    }

    /// Append densify progress to Caches + NSLog/print so CI can measure stalls even when
    /// unified-log predicates miss NSLog (46321458338: rate= absent from capture).
    static func densifyLog(_ message: String) {
        let line = "[densify] \(message)"
        NSLog("%@", line)
        print(line)
        guard let dir = cachesURL else { return }
        let url = dir.appendingPathComponent("sim-densify-progress.log")
        let stamp = String(format: "%.3f", Date().timeIntervalSince1970)
        let row = "\(stamp) \(line)\n"
        if FileManager.default.fileExists(atPath: url.path),
           let handle = try? FileHandle(forWritingTo: url) {
            defer { try? handle.close() }
            _ = try? handle.seekToEnd()
            if let data = row.data(using: .utf8) {
                try? handle.write(contentsOf: data)
            }
        } else {
            try? row.write(to: url, atomically: true, encoding: .utf8)
        }
    }
}
