import SceneKit
import UIKit

/// Soft HT hammock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHammockLook3D {

    static func applyAll(on root: SCNNode) {
        addCloth(on: root)
        addRopes(on: root)
        addTrees(on: root)
        addPillow(on: root)
        addBook(on: root)
        addHat(on: root)
        addStand(on: root)
        addDrink(on: root)
        addShade(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishHammockMaterials(on: root)
    }

    private static func addCloth(on root: SCNNode) {
        if root.childNode(withName: "htHammCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.hammockCloth()
        c.position = SCNVector3(p.x - 1.0, 0.7, p.z - 2.5)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addRopes(on root: SCNNode) {
        if root.childNode(withName: "htHammRopes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammRopes"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let r = GeometryKit3D.hammockRope(index: i)
            r.position = SCNVector3(p.x - 1.8 + Float(i) * 1.6, 1.2, p.z - 2.5)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addTrees(on root: SCNNode) {
        if root.childNode(withName: "htHammTrees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammTrees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let t = GeometryKit3D.hammockTree(index: i)
            t.position = SCNVector3(p.x - 1.9 + Float(i) * 1.8, 0, p.z - 2.5)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addPillow(on root: SCNNode) {
        if root.childNode(withName: "htHammPillow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammPillow"
        let p = WorldCoords3D.place(.lawn)
        let pillow = GeometryKit3D.hammockPillow()
        pillow.position = SCNVector3(p.x - 1.3, 0.8, p.z - 2.5)
        group.addChildNode(pillow); root.addChildNode(group)
    }

    private static func addBook(on root: SCNNode) {
        if root.childNode(withName: "htHammBook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammBook"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.hammockBook()
        b.position = SCNVector3(p.x - 0.7, 0.05, p.z - 2.3)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addHat(on root: SCNNode) {
        if root.childNode(withName: "htHammHat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammHat"
        let p = WorldCoords3D.place(.lawn)
        let h = GeometryKit3D.hammockHat()
        h.position = SCNVector3(p.x - 0.5, 0.05, p.z - 2.4)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addStand(on root: SCNNode) {
        if root.childNode(withName: "htHammStand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammStand"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.hammockStand()
        s.position = SCNVector3(p.x - 1.0, 0, p.z - 2.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addDrink(on root: SCNNode) {
        if root.childNode(withName: "htHammDrink", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammDrink"
        let p = WorldCoords3D.place(.lawn)
        let d = GeometryKit3D.hammockDrink()
        d.position = SCNVector3(p.x - 0.6, 0.05, p.z - 2.7)
        group.addChildNode(d); root.addChildNode(group)
    }

    private static func addShade(on root: SCNNode) {
        if root.childNode(withName: "htHammShade", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammShade"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.hammockShade()
        s.position = SCNVector3(p.x - 1.0, 2.0, p.z - 2.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htHammPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammPath"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.hammockPath(index: i)
            s.position = SCNVector3(p.x - 1.4 + Float(i) * 0.4, 0, p.z - 2.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htHammBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.hammockBase()
        b.position = SCNVector3(p.x - 1.0, 0, p.z - 2.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htHammShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHammShadow"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.hammockShadow()
        s.position = SCNVector3(p.x - 1.0, 0.01, p.z - 2.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishHammockMaterials(on root: SCNNode) {
        let prefixes = ["htHamm"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.88 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
