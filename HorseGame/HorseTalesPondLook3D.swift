import SceneKit
import UIKit

/// Soft HT pond accents near well — lily pads, reeds, dock, frogs, ripples, stepping stones.
/// Sibling post-build only; complements WaterLook without densify ownership.
enum HorseTalesPondLook3D {

    static func applyAll(on root: SCNNode) {
        addLilyPads(on: root)
        addReedBanks(on: root)
        addFishingDock(on: root)
        addRippleCards(on: root)
        addSteppingStones(on: root)
        addDragonflyPosts(on: root)
        addFrogLogs(on: root)
        addPondBench(on: root)
        polishPondMaterials(on: root)
    }

    // MARK: - Lily pads

    /// Soft lily pad cards on pond surface.
    private static func addLilyPads(on root: SCNNode) {
        if root.childNode(withName: "htLilyPads", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLilyPads"
        let p = WorldCoords3D.place(.well)
        for i in 0..<8 {
            let pad = GeometryKit3D.lilyPadNode()
            let a = Float(i) / 8 * .pi * 2
            pad.position = SCNVector3(p.x + cos(a) * 2.2 - 1.5, 0.06, p.z + sin(a) * 1.8 + 1.5)
            pad.eulerAngles.y = a
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }

    // MARK: - Reeds

    /// Soft reed banks around pond.
    private static func addReedBanks(on root: SCNNode) {
        if root.childNode(withName: "htReedBanks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htReedBanks"
        let p = WorldCoords3D.place(.well)
        for i in 0..<10 {
            let reed = GeometryKit3D.reedClump()
            let a = Float(i) / 10 * .pi * 2
            reed.position = SCNVector3(p.x + cos(a) * 3.2 - 1.5, 0, p.z + sin(a) * 2.8 + 1.5)
            group.addChildNode(reed)
        }
        root.addChildNode(group)
    }

    // MARK: - Dock

    /// Soft fishing dock plank.
    private static func addFishingDock(on root: SCNNode) {
        if root.childNode(withName: "htFishingDock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFishingDock"
        let p = WorldCoords3D.place(.well)
        let dock = GeometryKit3D.fishingDock()
        dock.position = SCNVector3(p.x - 3.5, 0, p.z + 1.5)
        group.addChildNode(dock)
        root.addChildNode(group)
    }

    // MARK: - Ripples

    /// Soft foam ripple cards — additive.
    private static func addRippleCards(on root: SCNNode) {
        if root.childNode(withName: "htPondRipples", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPondRipples"
        let p = WorldCoords3D.place(.well)
        for i in 0..<4 {
            let ripple = SCNNode(geometry: SCNPlane(width: 1.2, height: 1.2))
            let m = SCNMaterial()
            m.lightingModel = .constant
            m.diffuse.contents = TextureFactory3D.foamRipple
            m.transparency = 0.5
            m.blendMode = .add
            m.isDoubleSided = true
            ripple.geometry?.firstMaterial = m
            ripple.eulerAngles.x = -.pi / 2
            let a = Float(i) / 4 * .pi * 2
            ripple.position = SCNVector3(p.x + cos(a) * 1.2 - 1.5, 0.05, p.z + sin(a) * 1.0 + 1.5)
            ripple.castsShadow = false
            ripple.name = "htRipple-\(i)"
            group.addChildNode(ripple)
        }
        root.addChildNode(group)
    }

    // MARK: - Stepping stones

    /// Soft pond-edge stepping stones.
    private static func addSteppingStones(on root: SCNNode) {
        if root.childNode(withName: "htPondStones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPondStones"
        let p = WorldCoords3D.place(.well)
        for i in 0..<6 {
            let stone = GeometryKit3D.chunkyRock(radius: 0.25 + Float(i % 2) * 0.08)
            stone.position = SCNVector3(p.x - 2.0 + Float(i) * 0.55, 0, p.z + 3.2)
            group.addChildNode(stone)
        }
        root.addChildNode(group)
    }

    // MARK: - Dragonfly

    /// Soft dragonfly perch posts.
    private static func addDragonflyPosts(on root: SCNNode) {
        if root.childNode(withName: "htDragonflyPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDragonflyPosts"
        let p = WorldCoords3D.place(.well)
        for i in 0..<3 {
            let post = GeometryKit3D.dragonflyPost()
            post.position = SCNVector3(p.x + Float(i) * 1.5 - 2.0, 0, p.z + 3.8)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    // MARK: - Frog logs

    /// Soft frog-log seats at bank.
    private static func addFrogLogs(on root: SCNNode) {
        if root.childNode(withName: "htFrogLogs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFrogLogs"
        let p = WorldCoords3D.place(.well)
        for i in 0..<2 {
            let log = GeometryKit3D.mossyLog(length: 1.4)
            log.position = SCNVector3(p.x + 1.5 + Float(i) * 2.0, 0, p.z + 3.5)
            log.eulerAngles.y = Float(i) * 0.4
            group.addChildNode(log)
        }
        root.addChildNode(group)
    }

    // MARK: - Bench

    /// Soft pond-side picnic bench.
    private static func addPondBench(on root: SCNNode) {
        if root.childNode(withName: "htPondBench", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPondBench"
        let p = WorldCoords3D.place(.well)
        let bench = GeometryKit3D.picnicBench()
        bench.position = SCNVector3(p.x - 4.5, 0, p.z + 3.0)
        group.addChildNode(bench)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft wet greens + cool water — never pond-green turf multiply on dry grass.
    private static func polishPondMaterials(on root: SCNNode) {
        let names = [
            "htLilyPads", "htReedBanks", "htFishingDock", "htPondRipples",
            "htPondStones", "htDragonflyPosts", "htFrogLogs", "htPondBench",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("lily") || n.contains("reed") || n.contains("foliage") {
                        mat.roughness.contents = NSNumber(value: 0.92)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("ripple") || n.contains("water") {
                        mat.roughness.contents = NSNumber(value: 0.2)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
