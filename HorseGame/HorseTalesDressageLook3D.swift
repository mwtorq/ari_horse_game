import SceneKit
import UIKit

/// Soft HT dressage arena accents — letters, centerline, mirrors, judges booth, flowers.
/// Sibling post-build only; complements ArenaLook without densify ownership.
enum HorseTalesDressageLook3D {

    static func applyAll(on root: SCNNode) {
        addDressageLetters(on: root)
        addCenterlineRibbon(on: root)
        addMirrorCards(on: root)
        addJudgesBooth(on: root)
        addCornerFlowerCones(on: root)
        addLowRailPerimeter(on: root)
        addSandTextureCards(on: root)
        polishDressageMaterials(on: root)
    }

    // MARK: - Letters

    /// Soft dressage arena letters A–C–E–B style markers — ranch wood boards.
    private static func addDressageLetters(on root: SCNNode) {
        if root.childNode(withName: "htDressageLetters", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageLetters"
        let p = WorldCoords3D.place(.dressageArena)
        let labels = ["A", "B", "C", "E", "F", "H", "K", "M"]
        for (i, _) in labels.enumerated() {
            let a = Float(i) / Float(labels.count) * .pi * 2
            let marker = GeometryKit3D.dressageLetter(index: i)
            marker.position = SCNVector3(p.x + cos(a) * 9.0, 0, p.z + sin(a) * 6.0)
            marker.eulerAngles.y = a + .pi
            group.addChildNode(marker)
        }
        root.addChildNode(group)
    }

    // MARK: - Centerline

    /// Soft centerline ribbon — dry sand stripe, never green.
    private static func addCenterlineRibbon(on root: SCNNode) {
        if root.childNode(withName: "htDressageCenter", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageCenter"
        let p = WorldCoords3D.place(.dressageArena)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.centerlineStripe
        mat.transparency = 0.7
        mat.writesToDepthBuffer = false
        let line = SCNNode(geometry: SCNPlane(width: 0.25, height: 16.0))
        line.geometry?.firstMaterial = mat
        line.eulerAngles.x = -.pi / 2
        line.position = SCNVector3(p.x, 0.03, p.z)
        line.castsShadow = false
        group.addChildNode(line)
        // Soft X marker at center
        for rot: Float in [0.7, -0.7] {
            let xMark = SCNNode(geometry: SCNPlane(width: 0.2, height: 2.5))
            xMark.geometry?.firstMaterial = mat
            xMark.eulerAngles.x = -.pi / 2
            xMark.eulerAngles.y = rot
            xMark.position = SCNVector3(p.x, 0.035, p.z)
            xMark.castsShadow = false
            group.addChildNode(xMark)
        }
        root.addChildNode(group)
    }

    // MARK: - Mirrors

    /// Soft arena mirror cards along long side — subtle reflective sheets.
    private static func addMirrorCards(on root: SCNNode) {
        if root.childNode(withName: "htDressageMirrors", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageMirrors"
        let p = WorldCoords3D.place(.dressageArena)
        for i in 0..<4 {
            let mirror = GeometryKit3D.arenaMirror()
            mirror.position = SCNVector3(p.x - 10.0, 1.2, p.z - 4.5 + Float(i) * 3.0)
            mirror.eulerAngles.y = .pi / 2
            group.addChildNode(mirror)
        }
        root.addChildNode(group)
    }

    // MARK: - Judges booth

    /// Soft judges booth / table — ranch wood charm.
    private static func addJudgesBooth(on root: SCNNode) {
        if root.childNode(withName: "htJudgesBooth", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJudgesBooth"
        let p = WorldCoords3D.place(.dressageArena)
        let booth = GeometryKit3D.judgesBooth()
        booth.position = SCNVector3(p.x, 0, p.z + 8.5)
        group.addChildNode(booth)
        root.addChildNode(group)
    }

    // MARK: - Corner flowers

    /// Soft flower cones at dressage corners.
    private static func addCornerFlowerCones(on root: SCNNode) {
        if root.childNode(withName: "htDressageCorners", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageCorners"
        let p = WorldCoords3D.place(.dressageArena)
        let corners: [(Float, Float)] = [(-8, -5), (8, -5), (-8, 5), (8, 5)]
        for (i, c) in corners.enumerated() {
            let box = GeometryKit3D.windowBox(width: 0.7)
            box.position = SCNVector3(p.x + c.0, 0.1, p.z + c.1)
            group.addChildNode(box)
            let flower = GeometryKit3D.flowerTuft(scale: 1.0)
            flower.position = SCNVector3(p.x + c.0, 0.28, p.z + c.1)
            group.addChildNode(flower)
            let cone = GeometryKit3D.entryCone(color: i % 2 == 0
                ? UIColor(red: 0.85, green: 0.45, blue: 0.2, alpha: 1)
                : UIColor(red: 0.22, green: 0.4, blue: 0.55, alpha: 1))
            cone.position = SCNVector3(p.x + c.0 * 0.85, 0, p.z + c.1 * 0.85)
            group.addChildNode(cone)
        }
        root.addChildNode(group)
    }

    // MARK: - Low rail

    /// Soft low perimeter rail around dressage arena.
    private static func addLowRailPerimeter(on root: SCNNode) {
        if root.childNode(withName: "htDressageRail", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageRail"
        let p = WorldCoords3D.place(.dressageArena)
        for i in 0..<12 {
            let a0 = Float(i) / 12 * .pi * 2
            let a1 = Float(i + 1) / 12 * .pi * 2
            let x0 = p.x + cos(a0) * 10.0
            let z0 = p.z + sin(a0) * 6.5
            let x1 = p.x + cos(a1) * 10.0
            let z1 = p.z + sin(a1) * 6.5
            let midX = (x0 + x1) * 0.5
            let midZ = (z0 + z1) * 0.5
            let len = hypot(x1 - x0, z1 - z0)
            let bay = GeometryKit3D.splitRailBay(width: CGFloat(len))
            bay.position = SCNVector3(midX, 0, midZ)
            bay.eulerAngles.y = atan2(x1 - x0, z1 - z0)
            // Scale down height feel by lowering
            bay.position.y = -0.15
            group.addChildNode(bay)
        }
        root.addChildNode(group)
    }

    // MARK: - Sand cards

    /// Soft dry sand texture cards on arena floor.
    private static func addSandTextureCards(on root: SCNNode) {
        if root.childNode(withName: "htDressageSand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageSand"
        let p = WorldCoords3D.place(.dressageArena)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.arenaSand
        mat.roughness.contents = NSNumber(value: 0.95)
        for i in 0..<6 {
            let card = SCNNode(geometry: SCNPlane(width: 4.0, height: 3.0))
            card.geometry?.firstMaterial = mat
            card.eulerAngles.x = -.pi / 2
            card.position = SCNVector3(
                p.x + Float(i % 3) * 4.0 - 4.0,
                0.02,
                p.z + Float(i / 3) * 3.5 - 1.5
            )
            card.castsShadow = false
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishDressageMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("dressage") || name.contains("judge") || name.contains("mirror")
                || name.contains("letter") || name.contains("centerline") else { return }
            for mat in geo.materials {
                if name.contains("mirror") {
                    mat.roughness.contents = NSNumber(value: 0.15)
                    mat.metalness.contents = NSNumber(value: 0.6)
                } else if name.contains("sand") {
                    mat.lightingModel = .lambert
                    mat.roughness.contents = NSNumber(value: 0.96)
                } else {
                    mat.roughness.contents = NSNumber(value: 0.8)
                }
            }
        }
    }
}
