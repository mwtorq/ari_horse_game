import SceneKit
import UIKit

/// Soft HT herb drying accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHerbDryingLook3D {

    static func applyAll(on root: SCNNode) {
        addRack(on: root)
        addBundles(on: root)
        addTwine(on: root)
        addShelf(on: root)
        addJars(on: root)
        addLavender(on: root)
        addMint(on: root)
        addBasket(on: root)
        addScissors(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishHerbDryingMaterials(on: root)
    }

    private static func addRack(on root: SCNNode) {
        if root.childNode(withName: "htHerbRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbRack"
        let p = WorldCoords3D.place(.gardenPlots)
        let r = GeometryKit3D.herbDryingRack()
        r.position = SCNVector3(p.x - 2.5, 0, p.z - 2.0)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addBundles(on root: SCNNode) {
        if root.childNode(withName: "htHerbBundles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbBundles"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let b = GeometryKit3D.herbDryingBundle(index: i)
            b.position = SCNVector3(p.x - 2.9 + Float(i) * 0.2, 1.2, p.z - 2.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addTwine(on root: SCNNode) {
        if root.childNode(withName: "htHerbTwine", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbTwine"
        let p = WorldCoords3D.place(.gardenPlots)
        let t = GeometryKit3D.herbDryingTwine()
        t.position = SCNVector3(p.x - 2.5, 1.35, p.z - 2.0)
        group.addChildNode(t); root.addChildNode(group)
    }

    private static func addShelf(on root: SCNNode) {
        if root.childNode(withName: "htHerbShelf", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbShelf"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.herbDryingShelf()
        s.position = SCNVector3(p.x - 2.5, 0.5, p.z - 2.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addJars(on root: SCNNode) {
        if root.childNode(withName: "htHerbJars", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbJars"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let j = GeometryKit3D.herbDryingJar(index: i)
            j.position = SCNVector3(p.x - 2.8 + Float(i) * 0.25, 0.6, p.z - 2.0)
            group.addChildNode(j)
        }
        root.addChildNode(group)
    }

    private static func addLavender(on root: SCNNode) {
        if root.childNode(withName: "htHerbLav", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbLav"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let l = GeometryKit3D.herbDryingLavender(index: i)
            l.position = SCNVector3(p.x - 2.2 + Float(i) * 0.15, 0, p.z - 1.7)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addMint(on root: SCNNode) {
        if root.childNode(withName: "htHerbMint", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbMint"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let m = GeometryKit3D.herbDryingMint(index: i)
            m.position = SCNVector3(p.x - 2.9 + Float(i) * 0.15, 0, p.z - 1.7)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addBasket(on root: SCNNode) {
        if root.childNode(withName: "htHerbBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbBasket"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.herbDryingBasket()
        b.position = SCNVector3(p.x - 2.0, 0, p.z - 2.2)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addScissors(on root: SCNNode) {
        if root.childNode(withName: "htHerbScissors", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbScissors"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.herbDryingScissors()
        s.position = SCNVector3(p.x - 2.3, 0.55, p.z - 1.9)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htHerbPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbPath"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.herbDryingPath(index: i)
            s.position = SCNVector3(p.x - 2.8 + Float(i) * 0.4, 0, p.z - 1.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htHerbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.herbDryingBase()
        b.position = SCNVector3(p.x - 2.5, 0, p.z - 2.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htHerbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.herbDryingShadow()
        s.position = SCNVector3(p.x - 2.5, 0.01, p.z - 2.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishHerbDryingMaterials(on root: SCNNode) {
        let prefixes = ["htHerb"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.9 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
