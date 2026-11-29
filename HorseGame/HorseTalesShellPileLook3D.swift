import SceneKit
import UIKit

/// Soft HT ShellPile accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesShellPileLook3D {

    static func applyAll(on root: SCNNode) {
        addShellPile(on: root)
        addShellConch(on: root)
        addShellSand(on: root)
        addShellStar(on: root)
        addShellPearls(on: root)
        addShellBucket(on: root)
        addShellShovel(on: root)
        addShellKelp(on: root)
        addShellCloth(on: root)
        addShellNet(on: root)
        addShellBase(on: root)
        addShellShadow(on: root)
        polishShellPileMaterials(on: root)
    }

    private static func addShellPile(on root: SCNNode) {
        if root.childNode(withName: "htShellPile", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellPile"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let s = GeometryKit3D.shellPileShell(index: i)
            s.position = SCNVector3(p.x - 0.5 + Float(i % 4) * 0.12, 0.08 + Float(i / 4) * 0.06, p.z + 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addShellConch(on root: SCNNode) {
        if root.childNode(withName: "htShellConch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellConch"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.shellPileConch()
        c.position = SCNVector3(p.x - 0.35, 0.12, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addShellSand(on root: SCNNode) {
        if root.childNode(withName: "htShellSand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellSand"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.shellPileSand()
        s.position = SCNVector3(p.x - 0.4, 0.03, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addShellStar(on root: SCNNode) {
        if root.childNode(withName: "htShellStar", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellStar"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.shellPileStarfish()
        s.position = SCNVector3(p.x - 0.25, 0.06, p.z + 0.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addShellPearls(on root: SCNNode) {
        if root.childNode(withName: "htShellPearls", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellPearls"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let p2 = GeometryKit3D.shellPilePearl(index: i)
            p2.position = SCNVector3(p.x - 0.55 + Float(i) * 0.08, 0.1, p.z + 0.45)
            group.addChildNode(p2)
        }
        root.addChildNode(group)
    }

    private static func addShellBucket(on root: SCNNode) {
        if root.childNode(withName: "htShellBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellBucket"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.shellPileBucket()
        b.position = SCNVector3(p.x - 0.7, 0.12, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addShellShovel(on root: SCNNode) {
        if root.childNode(withName: "htShellShovel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellShovel"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.shellPileShovel()
        s.position = SCNVector3(p.x - 0.6, 0.2, p.z + 0.6)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addShellKelp(on root: SCNNode) {
        if root.childNode(withName: "htShellKelp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellKelp"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let k = GeometryKit3D.shellPileKelp(index: i)
            k.position = SCNVector3(p.x - 0.2 + Float(i) * 0.1, 0.12, p.z + 0.6)
            group.addChildNode(k)
        }
        root.addChildNode(group)
    }

    private static func addShellCloth(on root: SCNNode) {
        if root.childNode(withName: "htShellCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.shellPileCloth()
        c.position = SCNVector3(p.x - 0.4, 0.04, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addShellNet(on root: SCNNode) {
        if root.childNode(withName: "htShellNet", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellNet"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.shellPileNet()
        n.position = SCNVector3(p.x - 0.55, 0.05, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }

    private static func addShellBase(on root: SCNNode) {
        if root.childNode(withName: "htShellBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.shellPileBase()
        b.position = SCNVector3(p.x - 0.4, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addShellShadow(on root: SCNNode) {
        if root.childNode(withName: "htShellShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShellShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.shellPileShadow()
        sh.position = SCNVector3(p.x - 0.4, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishShellPileMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
