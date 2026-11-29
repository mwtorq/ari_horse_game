import SceneKit
import UIKit

/// Soft HT house-porch accents — rockers, mats, planters, bells, boot tray, swing.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPorchLook3D {

    static func applyAll(on root: SCNNode) {
        addRockingChairs(on: root)
        addWelcomeMat(on: root)
        addPorchPlanters(on: root)
        addDinnerBell(on: root)
        addBootTray(on: root)
        addPorchSwing(on: root)
        addWindChime(on: root)
        addMilkCan(on: root)
        polishPorchMaterials(on: root)
    }

    // MARK: - Rockers

    /// Soft twin rocking chairs on the house porch.
    private static func addRockingChairs(on root: SCNNode) {
        if root.childNode(withName: "htPorchRockers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPorchRockers"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let chair = GeometryKit3D.rockingChair()
            chair.position = SCNVector3(p.x - 1.2 + Float(i) * 1.8, 0.15, p.z + 2.4)
            group.addChildNode(chair)
        }
        root.addChildNode(group)
    }

    // MARK: - Welcome mat

    /// Soft woven welcome mat at the door.
    private static func addWelcomeMat(on root: SCNNode) {
        if root.childNode(withName: "htWelcomeMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWelcomeMat"
        let p = WorldCoords3D.place(.house)
        let mat = SCNNode(geometry: SCNPlane(width: 1.2, height: 0.7))
        let m = SCNMaterial()
        m.lightingModel = .lambert
        m.diffuse.contents = TextureFactory3D.welcomeMat
        m.roughness.contents = NSNumber(value: 0.95)
        mat.geometry?.firstMaterial = m
        mat.eulerAngles.x = -.pi / 2
        mat.position = SCNVector3(p.x, 0.16, p.z + 1.6)
        mat.castsShadow = false
        mat.name = "htWelcomeMatPlane"
        group.addChildNode(mat)
        root.addChildNode(group)
    }

    // MARK: - Planters

    /// Soft porch rail planters with foliage puffs.
    private static func addPorchPlanters(on root: SCNNode) {
        if root.childNode(withName: "htPorchPlanters", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPorchPlanters"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let pot = GeometryKit3D.porchPlanter()
            pot.position = SCNVector3(p.x - 2.4 + Float(i) * 1.5, 0.15, p.z + 3.0)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    // MARK: - Dinner bell

    /// Soft dinner bell on a post by the porch steps.
    private static func addDinnerBell(on root: SCNNode) {
        if root.childNode(withName: "htDinnerBell", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDinnerBell"
        let p = WorldCoords3D.place(.house)
        let bell = GeometryKit3D.dinnerBell()
        bell.position = SCNVector3(p.x + 3.2, 0, p.z + 2.0)
        group.addChildNode(bell)
        root.addChildNode(group)
    }

    // MARK: - Boot tray

    /// Soft boot / shoe tray beside the door.
    private static func addBootTray(on root: SCNNode) {
        if root.childNode(withName: "htBootTray", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootTray"
        let p = WorldCoords3D.place(.house)
        let tray = GeometryKit3D.bootTray()
        tray.position = SCNVector3(p.x + 1.4, 0.15, p.z + 1.5)
        group.addChildNode(tray)
        root.addChildNode(group)
    }

    // MARK: - Swing

    /// Soft porch swing hung from beam stand-in posts.
    private static func addPorchSwing(on root: SCNNode) {
        if root.childNode(withName: "htPorchSwing", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPorchSwing"
        let p = WorldCoords3D.place(.house)
        let swing = GeometryKit3D.porchSwing()
        swing.position = SCNVector3(p.x - 3.0, 0.15, p.z + 2.2)
        group.addChildNode(swing)
        root.addChildNode(group)
    }

    // MARK: - Wind chime

    /// Soft porch wind chime — ranch wood + soft tubes.
    private static func addWindChime(on root: SCNNode) {
        if root.childNode(withName: "htWindChime", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWindChime"
        let p = WorldCoords3D.place(.house)
        let chime = GeometryKit3D.windChime()
        chime.position = SCNVector3(p.x + 2.5, 2.4, p.z + 2.8)
        group.addChildNode(chime)
        root.addChildNode(group)
    }

    // MARK: - Milk can

    /// Soft milk can prop by porch steps.
    private static func addMilkCan(on root: SCNNode) {
        if root.childNode(withName: "htMilkCan", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMilkCan"
        let p = WorldCoords3D.place(.house)
        let can = GeometryKit3D.milkCan()
        can.position = SCNVector3(p.x - 2.8, 0.15, p.z + 1.4)
        group.addChildNode(can)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft dry wood + fabric — ranch neutrals, no harsh outlines.
    private static func polishPorchMaterials(on root: SCNNode) {
        let names = [
            "htPorchRockers", "htWelcomeMat", "htPorchPlanters", "htDinnerBell",
            "htBootTray", "htPorchSwing", "htWindChime", "htMilkCan",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("metal") || n.contains("bell") || n.contains("can") || n.contains("chime") {
                        mat.roughness.contents = NSNumber(value: 0.5)
                        mat.metalness.contents = NSNumber(value: 0.45)
                    } else if n.contains("fabric") || n.contains("cushion") || n.contains("mat") {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
