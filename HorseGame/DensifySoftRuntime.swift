import Foundation
import SceneKit
import UIKit
import Compression

/// Loads Soft densify tips from every `DensifyData/soft_tips.<stream>.json(.gz)`
/// shard (and legacy `soft_tips.json`) and rebuilds the former Soft Look3D accents.
enum DensifySoftRuntime {
    /// Densify stream ids — workers write soft_tips.<stream>.json.gz only.
    static let streamIds = ["ht", "worldmap", "opening", "htart"]

    struct Tip: Decodable {
        struct Part: Decodable {
            var name: String
            var rgba: [Double]
            var roughness: Double
            var radius: Double
            var scale: [Double]
        }

        struct Layout: Decodable {
            var count: Int
            var y: Float
            var ox0: Float
            var oxStep: Float
            var oz0: Float
            var ozStep: Float
            var cols: Int
        }

        var id: String
        var place: String
        var prefix: String
        var parts: [String: Part]
        var layout: [String: Layout]
    }

    private static var cachedTips: [Tip]?

    static func applyAll(on root: SCNNode) {
        for tip in loadTips() {
            apply(tip: tip, on: root)
        }
    }

    private static func loadTips() -> [Tip] {
        if let cachedTips { return cachedTips }
        var tips: [Tip] = []
        for url in softTipShardURLs() {
            do {
                let raw = try Data(contentsOf: url)
                let json = try decodeSoftPayload(raw, url: url)
                tips.append(contentsOf: try JSONDecoder().decode([Tip].self, from: json))
            } catch {
                assertionFailure("soft tips shard \(url.lastPathComponent) failed: \(error)")
            }
        }
        if tips.isEmpty {
            assertionFailure("no DensifyData soft_tips.<stream> shards in bundle")
        }
        cachedTips = tips
        return tips
    }

    private static func softTipShardURLs() -> [URL] {
        var urls: [URL] = []
        let bundle = Bundle.main
        for stream in streamIds {
            let base = "soft_tips.\(stream)"
            // Prefer plain JSON (reliable Bundle lookup), then .json.gz
            // (resource "soft_tips.ht.json" + ext "gz" — compound "json.gz" is flaky).
            if let json = bundle.url(forResource: base, withExtension: "json", subdirectory: "DensifyData")
                ?? bundle.url(forResource: base, withExtension: "json") {
                urls.append(json)
                continue
            }
            if let gz = bundle.url(forResource: "\(base).json", withExtension: "gz", subdirectory: "DensifyData")
                ?? bundle.url(forResource: "\(base).json", withExtension: "gz")
                ?? bundle.url(forResource: base, withExtension: "json.gz", subdirectory: "DensifyData") {
                urls.append(gz)
            }
        }
        // Legacy unsharded migration fallback
        if urls.isEmpty {
            if let json = bundle.url(forResource: "soft_tips", withExtension: "json", subdirectory: "DensifyData")
                ?? bundle.url(forResource: "soft_tips", withExtension: "json") {
                urls.append(json)
            } else if let gz = bundle.url(forResource: "soft_tips.json", withExtension: "gz", subdirectory: "DensifyData")
                ?? bundle.url(forResource: "soft_tips", withExtension: "json.gz", subdirectory: "DensifyData") {
                urls.append(gz)
            }
        }
        return urls.sorted { $0.lastPathComponent < $1.lastPathComponent }
    }

    private static func decodeSoftPayload(_ data: Data, url: URL) throws -> Data {
        if url.pathExtension == "gz" || url.lastPathComponent.hasSuffix(".json.gz") {
            return try gunzip(data)
        }
        return data
    }

    private static func gunzip(_ data: Data) throws -> Data {
        guard data.count > 10, data[0] == 0x1f, data[1] == 0x8b else { return data }
        var offset = 10
        let flags = data[3]
        if flags & 0x04 != 0 {
            let xlen = Int(data[offset]) | (Int(data[offset + 1]) << 8)
            offset += 2 + xlen
        }
        if flags & 0x08 != 0 {
            while offset < data.count && data[offset] != 0 { offset += 1 }
            offset += 1
        }
        if flags & 0x10 != 0 {
            while offset < data.count && data[offset] != 0 { offset += 1 }
            offset += 1
        }
        if flags & 0x02 != 0 { offset += 2 }
        guard offset + 8 <= data.count else { throw CocoaError(.fileReadCorruptFile) }
        let deflate = data.subdata(in: offset..<(data.count - 8))
        // zlib-wrapped inflate: prepend a generic zlib header to raw DEFLATE from gzip.
        var zlibData = Data([0x78, 0x01])
        zlibData.append(deflate)
        var dest = Data(count: max(deflate.count * 16, 256 * 1024))
        let written = dest.withUnsafeMutableBytes { destBuf -> Int in
            deflate.withUnsafeBytes { srcBuf -> Int in
                // Decode raw DEFLATE via zlib stream by feeding zlibData
                return zlibData.withUnsafeBytes { zBuf -> Int in
                    guard let d = destBuf.bindMemory(to: UInt8.self).baseAddress,
                          let s = zBuf.bindMemory(to: UInt8.self).baseAddress
                    else { return 0 }
                    return compression_decode_buffer(
                        d, destBuf.count,
                        s, zlibData.count,
                        nil,
                        COMPRESSION_ZLIB
                    )
                }
            }
        }
        // Prefer direct raw inflate into growing buffer via stream API
        if written == 0 {
            return try inflateRawDeflate(deflate)
        }
        return dest.prefix(written)
    }

    private static func inflateRawDeflate(_ deflate: Data) throws -> Data {
        var stream = compression_stream()
        var status = compression_stream_init(&stream, COMPRESSION_STREAM_DECODE, COMPRESSION_ZLIB)
        guard status != COMPRESSION_STATUS_ERROR else { throw CocoaError(.fileReadCorruptFile) }
        defer { compression_stream_destroy(&stream) }

        // Feed a zlib header then the raw deflate bytes.
        var input = Data([0x78, 0x01])
        input.append(deflate)
        var output = Data()
        let chunk = 256 * 1024
        var srcOffset = 0
        while srcOffset < input.count {
            let slice = input.subdata(in: srcOffset..<input.count)
            var dst = Data(count: chunk)
            let produced: Int = dst.withUnsafeMutableBytes { destBuf in
                slice.withUnsafeBytes { srcBuf in
                    guard let d = destBuf.bindMemory(to: UInt8.self).baseAddress,
                          let s = srcBuf.bindMemory(to: UInt8.self).baseAddress
                    else { return 0 }
                    stream.src_ptr = UnsafePointer(s)
                    stream.src_size = slice.count
                    stream.dst_ptr = d
                    stream.dst_size = destBuf.count
                    status = compression_stream_process(
                        &stream,
                        Int32(COMPRESSION_STREAM_FINALIZE.rawValue)
                    )
                    return destBuf.count - stream.dst_size
                }
            }
            if status == COMPRESSION_STATUS_ERROR { throw CocoaError(.fileReadCorruptFile) }
            if produced > 0 { output.append(dst.prefix(produced)) }
            srcOffset = input.count - stream.src_size
            if status == COMPRESSION_STATUS_END { break }
            if produced == 0 && stream.src_size == 0 { break }
        }
        if output.isEmpty { throw CocoaError(.fileReadCorruptFile) }
        return output
    }

    private static func apply(tip: Tip, on root: SCNNode) {
        guard let place = WorldPlace(rawValue: tip.place) else { return }
        let origin = WorldCoords3D.place(place)
        let groups: [(layoutKey: String, partKey: String, groupName: String)] = [
            ("blooms", "bloom", "ht\(tip.prefix)Blooms"),
            ("stems", "stem", "ht\(tip.prefix)Stems"),
            ("leaves", "leaf", "ht\(tip.prefix)Leaves"),
            ("bees", "bee", "ht\(tip.prefix)Bees"),
            ("dew", "dew", "ht\(tip.prefix)Dew"),
            ("grass", "grass", "ht\(tip.prefix)Grass"),
            ("butterfly", "butterfly", "ht\(tip.prefix)Butterfly"),
            ("stone", "stone", "ht\(tip.prefix)Stone"),
            ("soil", "soil", "ht\(tip.prefix)Soil"),
            ("cloth", "cloth", "ht\(tip.prefix)Cloth"),
            ("base", "base", "ht\(tip.prefix)Base"),
            ("shadow", "shadow", "ht\(tip.prefix)Shadow"),
        ]
        for g in groups {
            guard let layout = tip.layout[g.layoutKey], let part = tip.parts[g.partKey] else { continue }
            if root.childNode(withName: g.groupName, recursively: false) != nil { continue }
            let group = SCNNode()
            group.name = g.groupName
            let col = layout.cols > 0 ? layout.cols : 1
            for i in 0..<layout.count {
                let node = GeometryKit3D.densifySoftPart(
                    name: part.name,
                    rgba: part.rgba,
                    roughness: part.roughness,
                    radius: part.radius,
                    scale: part.scale,
                    index: i
                )
                let ox: Float
                let oz: Float
                if col == 4 && (layout.oxStep != 0 || layout.ozStep != 0) && layout.count > 1 {
                    ox = layout.ox0 + Float(i % 4) * layout.oxStep
                    oz = layout.oz0 + Float(i / 4) * layout.ozStep
                } else if layout.oxStep != 0 || layout.ozStep != 0 {
                    ox = layout.ox0 + Float(i) * layout.oxStep
                    oz = layout.oz0 + Float(i) * layout.ozStep
                } else {
                    ox = layout.ox0
                    oz = layout.oz0
                }
                node.position = SCNVector3(origin.x + ox, layout.y, origin.z + oz)
                group.addChildNode(node)
            }
            root.addChildNode(group)
        }
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

extension GeometryKit3D {
    /// Runtime factory replacing densify-generated soft*Bloom/Stem/… Swift methods.
    static func densifySoftPart(
        name: String,
        rgba: [Double],
        roughness: Double,
        radius: Double,
        scale: [Double],
        index: Int
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "\(name)-\(index)"
        let sphere = SCNNode(geometry: SCNSphere(radius: CGFloat(radius)))
        let sx = scale.count > 0 ? Float(scale[0]) : 1.2
        let sy = scale.count > 1 ? Float(scale[1]) : 0.55
        let sz = scale.count > 2 ? Float(scale[2]) : 1.2
        sphere.scale = SCNVector3(sx, sy, sz)
        let r = rgba.count > 0 ? CGFloat(rgba[0]) : 0.5
        let g = rgba.count > 1 ? CGFloat(rgba[1]) : 0.45
        let b = rgba.count > 2 ? CGFloat(rgba[2]) : 0.35
        let a = rgba.count > 3 ? CGFloat(rgba[3]) : 1
        sphere.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: r, green: g, blue: b, alpha: a),
            roughness: CGFloat(roughness)
        )
        root.addChildNode(sphere)
        return root
    }
}
