import SceneKit
import UIKit

/// Soft HT jump arena accents — oxers, standards, ground lines, flower boxes, timers.
/// Sibling post-build only; complements ArenaLook without densify ownership.
enum HorseTalesJumpLook3D {

    static func applyAll(on root: SCNNode) {
        addJumpOxers(on: root)
        addJumpStandards(on: root)
        addGroundLines(on: root)
        addJumpFlowerBoxes(on: root)
        addTimerBooth(on: root)
        addWarmupRails(on: root)
        addJumpNumbers(on: root)
        addLiverpoolAccent(on: root)
        polishJumpMaterials(on: root)
    }

    // MARK: - Liverpool

    /// Soft liverpool water tray under one oxer — contained HT blue, never green ground.
    private static func addLiverpoolAccent(on root: SCNNode) {
        if root.childNode(withName: "htLiverpool", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLiverpool"
        let p = WorldCoords3D.place(.jumpArena)
        let tray = GeometryKit3D.waterTrough(width: 2.4)
        tray.position = SCNVector3(p.x + 5.0, 0, p.z)
        tray.eulerAngles.y = .pi / 2
        group.addChildNode(tray)
        let foam = GeometryKit3D.foamCard(
            width: 2.0,
            height: 0.35,
            material: {
                let m = SCNMaterial()
                m.lightingModel = .constant
                m.diffuse.contents = TextureFactory3D.foamRipple
                m.transparency = 0.55
                m.isDoubleSided = true
                m.writesToDepthBuffer = false
                return m
            }()
        )
        foam.eulerAngles.x = -.pi / 2
        foam.position = SCNVector3(p.x + 5.0, 0.32, p.z)
        group.addChildNode(foam)
        root.addChildNode(group)
    }

    // MARK: - Oxers

    /// Soft oxer / vertical jump pairs — ranch wood rails, never kit cubes.
    private static func addJumpOxers(on root: SCNNode) {
        if root.childNode(withName: "htJumpOxers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpOxers"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<4 {
            let oxer = GeometryKit3D.jumpOxer(spread: CGFloat(0.4 + Double(i % 2) * 0.25))
            let a = Float(i) / 4 * .pi * 2
            oxer.position = SCNVector3(p.x + cos(a) * 5.0, 0, p.z + sin(a) * 4.0)
            oxer.eulerAngles.y = a + .pi / 2
            group.addChildNode(oxer)
        }
        root.addChildNode(group)
    }

    // MARK: - Standards

    /// Soft jump standards (wing uprights) at course ends.
    private static func addJumpStandards(on root: SCNNode) {
        if root.childNode(withName: "htJumpStandards", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpStandards"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<6 {
            let std = GeometryKit3D.jumpStandard()
            let a = Float(i) / 6 * .pi * 2 + 0.3
            std.position = SCNVector3(p.x + cos(a) * 7.5, 0, p.z + sin(a) * 5.5)
            group.addChildNode(std)
        }
        root.addChildNode(group)
    }

    // MARK: - Ground lines

    /// Soft ground-line poles before jumps — dry wood.
    private static func addGroundLines(on root: SCNNode) {
        if root.childNode(withName: "htJumpGroundLines", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpGroundLines"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<4 {
            let a = Float(i) / 4 * .pi * 2
            let pole = GeometryKit3D.softRailBar(length: 3.0, radius: 0.06)
            pole.position = SCNVector3(
                p.x + cos(a) * 4.2,
                0.06,
                p.z + sin(a) * 3.2
            )
            pole.eulerAngles.y = a + .pi / 2
            group.addChildNode(pole)
        }
        root.addChildNode(group)
    }

    // MARK: - Flower boxes

    /// Soft jump wing flower boxes — HT charm.
    private static func addJumpFlowerBoxes(on root: SCNNode) {
        if root.childNode(withName: "htJumpFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpFlowers"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let box = GeometryKit3D.windowBox(width: 0.75)
            box.position = SCNVector3(p.x + cos(a) * 6.0, 0.1, p.z + sin(a) * 4.5)
            group.addChildNode(box)
            let flower = GeometryKit3D.flowerTuft(scale: 0.85)
            flower.position = SCNVector3(p.x + cos(a) * 6.0, 0.28, p.z + sin(a) * 4.5)
            group.addChildNode(flower)
        }
        root.addChildNode(group)
    }

    // MARK: - Timer booth

    /// Soft timer / secretary booth at jump arena edge.
    private static func addTimerBooth(on root: SCNNode) {
        if root.childNode(withName: "htJumpTimer", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpTimer"
        let p = WorldCoords3D.place(.jumpArena)
        let booth = GeometryKit3D.judgesBooth()
        booth.position = SCNVector3(p.x + 9.0, 0, p.z)
        booth.eulerAngles.y = -.pi / 2
        group.addChildNode(booth)
        root.addChildNode(group)
    }

    // MARK: - Warmup rails

    /// Soft warmup ring rail beside jump arena.
    private static func addWarmupRails(on root: SCNNode) {
        if root.childNode(withName: "htJumpWarmup", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpWarmup"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<6 {
            let bay = GeometryKit3D.splitRailBay(width: 2.4)
            bay.position = SCNVector3(p.x - 11.0, 0, p.z - 5.0 + Float(i) * 2.4)
            bay.eulerAngles.y = .pi / 2
            group.addChildNode(bay)
        }
        root.addChildNode(group)
    }

    // MARK: - Jump numbers

    /// Soft course number markers.
    private static func addJumpNumbers(on root: SCNNode) {
        if root.childNode(withName: "htJumpNumbers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpNumbers"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<6 {
            let a = Float(i) / 6 * .pi * 2
            let plate = GeometryKit3D.stallNamePlate(index: i)
            plate.position = SCNVector3(p.x + cos(a) * 5.5, 0.9, p.z + sin(a) * 4.2)
            group.addChildNode(plate)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishJumpMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("jump") || name.contains("oxer") || name.contains("standard")
                || name.contains("warmup") || name.contains("groundline") else { return }
            for mat in geo.materials {
                mat.roughness.contents = NSNumber(value: 0.8)
                mat.metalness.contents = NSNumber(value: 0.02)
                if name.contains("rail") || name.contains("pole") {
                    if mat.diffuse.contents == nil {
                        mat.diffuse.contents = TextureFactory3D.jumpRail
                    }
                }
            }
        }
    }
}
