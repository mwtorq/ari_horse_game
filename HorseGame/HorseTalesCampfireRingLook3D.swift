import SceneKit
import UIKit

/// Soft HT CampfireRing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCampfireRingLook3D {

    static func applyAll(on root: SCNNode) {
        addCampfireRing(on: root)
        addCampfireLogs(on: root)
        addCampfireFlame(on: root)
        addCampfireEmber(on: root)
        addCampfireGrill(on: root)
        addCampfirePoker(on: root)
        addCampfireStools(on: root)
        addCampfireAsh(on: root)
        addCampfireKindling(on: root)
        addCampfireSpark(on: root)
        addCampfireBase(on: root)
        addCampfireShadow(on: root)
        polishCampfireRingMaterials(on: root)
    }

    private static func addCampfireRing(on root: SCNNode) {
        if root.childNode(withName: "htCampfireRing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireRing"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.campfireRingStone(index: i)
            let a = Float(i) * (.pi * 2 / 8)
            s.position = SCNVector3(p.x + cos(a) * 0.45, 0.06, p.z + 2.2 + sin(a) * 0.45)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addCampfireLogs(on root: SCNNode) {
        if root.childNode(withName: "htCampfireLogs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireLogs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let log = GeometryKit3D.campfireLog(index: i)
            log.position = SCNVector3(p.x + Float(i) * 0.08 - 0.08, 0.1, p.z + 2.2)
            log.eulerAngles.y = Float(i) * 0.7
            group.addChildNode(log)
        }
        root.addChildNode(group)
    }

    private static func addCampfireFlame(on root: SCNNode) {
        if root.childNode(withName: "htCampfireFlame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireFlame"
        let p = WorldCoords3D.place(.forest)
        let f = GeometryKit3D.campfireFlame()
        f.position = SCNVector3(p.x, 0.28, p.z + 2.2)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addCampfireEmber(on root: SCNNode) {
        if root.childNode(withName: "htCampfireEmber", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireEmber"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let e = GeometryKit3D.campfireEmber()
            e.position = SCNVector3(p.x + Float(i) * 0.06 - 0.12, 0.08, p.z + 2.15 + Float(i % 2) * 0.05)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addCampfireGrill(on root: SCNNode) {
        if root.childNode(withName: "htCampfireGrill", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireGrill"
        let p = WorldCoords3D.place(.forest)
        let g = GeometryKit3D.campfireGrill()
        g.position = SCNVector3(p.x, 0.35, p.z + 2.2)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addCampfirePoker(on root: SCNNode) {
        if root.childNode(withName: "htCampfirePoker", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfirePoker"
        let p = WorldCoords3D.place(.forest)
        let pk = GeometryKit3D.campfirePoker()
        pk.position = SCNVector3(p.x + 0.55, 0.15, p.z + 2.0)
        group.addChildNode(pk)
        root.addChildNode(group)
    }

    private static func addCampfireStools(on root: SCNNode) {
        if root.childNode(withName: "htCampfireStools", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireStools"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.campfireStool(index: i)
            let a = Float(i) * 2.0 + 0.4
            s.position = SCNVector3(p.x + cos(a) * 0.95, 0, p.z + 2.2 + sin(a) * 0.95)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addCampfireAsh(on root: SCNNode) {
        if root.childNode(withName: "htCampfireAsh", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireAsh"
        let p = WorldCoords3D.place(.forest)
        let a = GeometryKit3D.campfireAsh()
        a.position = SCNVector3(p.x, 0.02, p.z + 2.2)
        group.addChildNode(a)
        root.addChildNode(group)
    }

    private static func addCampfireKindling(on root: SCNNode) {
        if root.childNode(withName: "htCampfireKindling", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireKindling"
        let p = WorldCoords3D.place(.forest)
        let k = GeometryKit3D.campfireKindling()
        k.position = SCNVector3(p.x - 0.7, 0, p.z + 2.5)
        group.addChildNode(k)
        root.addChildNode(group)
    }

    private static func addCampfireSpark(on root: SCNNode) {
        if root.childNode(withName: "htCampfireSpark", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireSpark"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let s = GeometryKit3D.campfireSpark()
            s.position = SCNVector3(p.x + Float(i) * 0.04 - 0.06, 0.4 + Float(i) * 0.05, p.z + 2.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addCampfireBase(on root: SCNNode) {
        if root.childNode(withName: "htCampfireBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.campfireBase()
        b.position = SCNVector3(p.x, 0.01, p.z + 2.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCampfireShadow(on root: SCNNode) {
        if root.childNode(withName: "htCampfireShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCampfireShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.campfireShadow()
        sh.position = SCNVector3(p.x, 0.005, p.z + 2.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCampfireRingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
