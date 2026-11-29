import Foundation
import SceneKit
import UIKit

/// Launch-arg toggles for one-shot CI root-cause matrix (not product features).
/// Examples: `-SimDiagBaseGrassOff` `-SimDiagRiderCapsule` `-SimDiagRiderBlinn`
/// `-SimDiagOpeningNoIBL` `-SimDiagOpeningDimLights` `-SimDiagOpeningNoHDR` `-SimDiagOpeningNoBackground`
enum SimDiagGate {
    static var baseGrassOff: Bool { flag("-SimDiagBaseGrassOff") }
    static var riderCapsule: Bool { flag("-SimDiagRiderCapsule") }
    static var riderBlinn: Bool { flag("-SimDiagRiderBlinn") }
    static var openingNoIBL: Bool { flag("-SimDiagOpeningNoIBL") }
    static var openingDimLights: Bool { flag("-SimDiagOpeningDimLights") }
    static var openingNoHDR: Bool { flag("-SimDiagOpeningNoHDR") }
    static var openingNoBackground: Bool { flag("-SimDiagOpeningNoBackground") }

    static var anyOpening: Bool {
        openingNoIBL || openingDimLights || openingNoHDR || openingNoBackground
    }

    static var anyRanch: Bool {
        baseGrassOff || riderCapsule || riderBlinn
    }

    private static func flag(_ name: String) -> Bool {
        ProcessInfo.processInfo.arguments.contains(name)
    }

    /// Force rider USDZ materials to non-chrome Blinn and clear scene IBL.
    static func applyRiderBlinn(on rider: SCNNode, scene: SCNScene?) {
        guard riderBlinn else { return }
        let rewrite: (SCNNode) -> Void = { node in
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                mat.lightingModel = .blinn
                mat.metalness.contents = NSNumber(value: 0.0)
                mat.reflective.contents = nil
                mat.roughness.contents = NSNumber(value: 0.85)
            }
        }
        rewrite(rider)
        rider.enumerateChildNodes { node, _ in rewrite(node) }
        scene?.lightingEnvironment.contents = nil
        scene?.lightingEnvironment.intensity = 0
        NSLog("[sim-diag] applied RiderBlinn (blinn/metalness0/reflective nil, IBL nil)")
    }

    static func applyOpeningDiagnostics(to scene: SCNScene, camera: SCNNode) {
        if openingNoIBL {
            scene.lightingEnvironment.contents = nil
            scene.lightingEnvironment.intensity = 0
            NSLog("[sim-diag] OpeningNoIBL")
        }
        if openingNoBackground {
            scene.background.contents = UIColor(red: 0.12, green: 0.12, blue: 0.16, alpha: 1)
            NSLog("[sim-diag] OpeningNoBackground → dark solid")
        }
        if openingDimLights {
            scene.rootNode.enumerateChildNodes { node, _ in
                guard let light = node.light else { return }
                light.intensity = light.intensity * 0.1
            }
            NSLog("[sim-diag] OpeningDimLights ×0.1")
        }
        if openingNoHDR, let cam = camera.camera {
            cam.wantsHDR = false
            cam.wantsExposureAdaptation = false
            cam.exposureOffset = 0
            cam.bloomIntensity = 0
            cam.bloomThreshold = 1
            cam.minimumExposure = 0
            cam.maximumExposure = 0
            NSLog("[sim-diag] OpeningNoHDR exposure/bloom forced off")
        }
    }
}

/// Stdout (+ Caches file) material / light / camera dump for CI log inspection.
enum SimDiagDump {
    private static var didDump = false

    static func dumpRanch(scene: SCNScene, rider: SCNNode, ranchRoot: SCNNode) {
        var lines: [String] = []
        lines.append("=== sim-diag RANCH ===")
        lines.append("flags grassOff=\(SimDiagGate.baseGrassOff) capsule=\(SimDiagGate.riderCapsule) blinn=\(SimDiagGate.riderBlinn)")

        // One blade sample
        var bladeLogged = false
        ranchRoot.enumerateChildNodes { node, stop in
            guard !bladeLogged, let geo = node.geometry, let mat = geo.firstMaterial else { return }
            let name = (node.name ?? "").lowercased()
            let looksBlade = name.contains("blade") || name.contains("grass") || name.contains("tuft")
                || name.contains("clump") || geo.sources.contains(where: { $0.semantic == .texcoord })
            // Prefer taperedBlade-sized custom geo (vertex count small) with foliage-ish material
            guard looksBlade || (geo.sources.contains(where: { $0.semantic == .vertex }) && mat.isDoubleSided) else { return }
            lines.append(contentsOf: describeMaterial(prefix: "blade", node: node, mat: mat))
            bladeLogged = true
            stop.pointee = true
        }
        if !bladeLogged {
            lines.append("blade: (none found)")
        }

        // One rider part
        var riderLogged = false
        rider.enumerateChildNodes { node, stop in
            guard !riderLogged, let geo = node.geometry, let mat = geo.firstMaterial else { return }
            lines.append(contentsOf: describeMaterial(prefix: "riderPart", node: node, mat: mat))
            riderLogged = true
            stop.pointee = true
        }
        if !riderLogged, let geo = rider.geometry, let mat = geo.firstMaterial {
            lines.append(contentsOf: describeMaterial(prefix: "riderPart", node: rider, mat: mat))
            riderLogged = true
        }
        if !riderLogged {
            lines.append("riderPart: (none found)")
        }

        lines.append(contentsOf: describeLights(in: scene))
        if let cam = scene.rootNode.childNode(withName: "camera", recursively: true)?.camera
            ?? scene.rootNode.childNodes.first(where: { $0.camera != nil })?.camera {
            lines.append(contentsOf: describeCamera(cam))
        } else {
            // Immersive cam may be unnamed — search any camera
            var found: SCNCamera?
            scene.rootNode.enumerateChildNodes { n, s in
                if let c = n.camera { found = c; s.pointee = true }
            }
            if let cam = found {
                lines.append(contentsOf: describeCamera(cam))
            }
        }
        lines.append("IBL contents=\(describeContents(scene.lightingEnvironment.contents)) intensity=\(scene.lightingEnvironment.intensity)")
        lines.append("background=\(describeContents(scene.background.contents))")
        emit(lines)
    }

    static func dumpOpening(scene: SCNScene, camera: SCNNode) {
        var lines: [String] = []
        lines.append("=== sim-diag OPENING ===")
        lines.append("flags noIBL=\(SimDiagGate.openingNoIBL) dim=\(SimDiagGate.openingDimLights) noHDR=\(SimDiagGate.openingNoHDR) noBg=\(SimDiagGate.openingNoBackground)")

        // One material from room (first geometry with material)
        var matLogged = false
        scene.rootNode.enumerateChildNodes { node, stop in
            guard !matLogged, let geo = node.geometry, let mat = geo.firstMaterial else { return }
            lines.append(contentsOf: describeMaterial(prefix: "openingPart", node: node, mat: mat))
            matLogged = true
            stop.pointee = true
        }
        lines.append(contentsOf: describeLights(in: scene))
        if let cam = camera.camera {
            lines.append(contentsOf: describeCamera(cam))
        }
        lines.append("IBL contents=\(describeContents(scene.lightingEnvironment.contents)) intensity=\(scene.lightingEnvironment.intensity)")
        lines.append("background=\(describeContents(scene.background.contents))")
        emit(lines)
    }

    private static func describeMaterial(prefix: String, node: SCNNode, mat: SCNMaterial) -> [String] {
        [
            "\(prefix): name=\(node.name ?? "?") lightingModel=\(lightingModelName(mat.lightingModel))",
            "  diffuse=\(describeContents(mat.diffuse.contents)) emissive=\(describeContents(mat.emission.contents)) emissiveIntensity=\(mat.emission.intensity)",
            "  metalness=\(describeContents(mat.metalness.contents)) roughness=\(describeContents(mat.roughness.contents)) reflective=\(describeContents(mat.reflective.contents))",
        ]
    }

    private static func describeLights(in scene: SCNScene) -> [String] {
        var lines = ["lights:"]
        scene.rootNode.enumerateChildNodes { node, _ in
            guard let light = node.light else { return }
            let temp: String
            if #available(iOS 10.0, *) {
                temp = String(format: "%.0fK", light.temperature)
            } else {
                temp = "?"
            }
            lines.append(
                "  \(node.name ?? "?") type=\(lightTypeName(light.type)) intensity=\(light.intensity) temperature=\(temp) color=\(String(describing: light.color))"
            )
        }
        return lines
    }

    private static func describeCamera(_ cam: SCNCamera) -> [String] {
        [
            "camera: wantsHDR=\(cam.wantsHDR) exposureOffset=\(cam.exposureOffset) bloomIntensity=\(cam.bloomIntensity) wantsExposureAdaptation=\(cam.wantsExposureAdaptation) saturation=\(cam.saturation) contrast=\(cam.contrast)",
        ]
    }

    private static func emit(_ lines: [String]) {
        let body = lines.joined(separator: "\n")
        for line in lines {
            NSLog("%@", "[sim-diag] \(line)")
        }
        if let dir = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first {
            let url = dir.appendingPathComponent("sim-diag-log.txt")
            let existing = (try? String(contentsOf: url, encoding: .utf8)) ?? ""
            try? (existing + body + "\n\n").write(to: url, atomically: true, encoding: .utf8)
        }
        print(body)
    }

    private static func lightingModelName(_ m: SCNMaterial.LightingModel) -> String {
        switch m {
        case .physicallyBased: return "physicallyBased"
        case .blinn: return "blinn"
        case .lambert: return "lambert"
        case .phong: return "phong"
        case .constant: return "constant"
        case .shadowOnly: return "shadowOnly"
        default: return "other"
        }
    }

    private static func lightTypeName(_ t: SCNLight.LightType) -> String {
        switch t {
        case .ambient: return "ambient"
        case .directional: return "directional"
        case .omni: return "omni"
        case .spot: return "spot"
        case .IES: return "IES"
        case .probe: return "probe"
        case .area: return "area"
        default: return "other"
        }
    }

    private static func describeContents(_ any: Any?) -> String {
        guard let any else { return "nil" }
        if let n = any as? NSNumber { return "NSNumber(\(n))" }
        if let c = any as? UIColor {
            var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
            c.getRed(&r, green: &g, blue: &b, alpha: &a)
            return String(format: "UIColor(%.2f,%.2f,%.2f,%.2f)", r, g, b, a)
        }
        if let img = any as? UIImage {
            return "UIImage(\(Int(img.size.width))x\(Int(img.size.height)))"
        }
        if any is String { return "String" }
        return String(describing: type(of: any))
    }
}
