import SceneKit
import UIKit

/// Soft HT BirdBathExpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBirdBathExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addBathBasin(on: root)
        addBathPedestal(on: root)
        addBathWater(on: root)
        addBathBirds(on: root)
        addBathRipples(on: root)
        addBathPerch(on: root)
        addBathMoss(on: root)
        addBathFlowers(on: root)
        addBathSeed(on: root)
        addBathBaseStone(on: root)
        addBathBase(on: root)
        addBathShadow(on: root)
        polishBirdBathExpandMaterials(on: root)
    }

    private static func addBathBasin(on root: SCNNode) {
        if root.childNode(withName: "htBathBasin", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathBasin"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.birdBathExpandBasin()
        b.position = SCNVector3(p.x - 1.0, 0.85, p.z - 1.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBathPedestal(on root: SCNNode) {
        if root.childNode(withName: "htBathPedestal", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathPedestal"
        let p = WorldCoords3D.place(.lawn)
        let p2 = GeometryKit3D.birdBathExpandPedestal()
        p2.position = SCNVector3(p.x - 1.0, 0.35, p.z - 1.2)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addBathWater(on root: SCNNode) {
        if root.childNode(withName: "htBathWater", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathWater"
        let p = WorldCoords3D.place(.lawn)
        let w = GeometryKit3D.birdBathExpandWater()
        w.position = SCNVector3(p.x - 1.0, 0.9, p.z - 1.2)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addBathBirds(on root: SCNNode) {
        if root.childNode(withName: "htBathBirds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathBirds"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.birdBathExpandBird(index: i)
            b.position = SCNVector3(p.x - 1.15 + Float(i) * 0.3, 0.95, p.z - 1.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addBathRipples(on root: SCNNode) {
        if root.childNode(withName: "htBathRipples", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathRipples"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let r = GeometryKit3D.birdBathExpandRipple(index: i)
            r.position = SCNVector3(p.x - 1.0, 0.92, p.z - 1.2)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addBathPerch(on root: SCNNode) {
        if root.childNode(withName: "htBathPerch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathPerch"
        let p = WorldCoords3D.place(.lawn)
        let p2 = GeometryKit3D.birdBathExpandPerch()
        p2.position = SCNVector3(p.x - 1.0, 0.95, p.z - 1.0)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addBathMoss(on root: SCNNode) {
        if root.childNode(withName: "htBathMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathMoss"
        let p = WorldCoords3D.place(.lawn)
        let m = GeometryKit3D.birdBathExpandMoss()
        m.position = SCNVector3(p.x - 0.7, 0.75, p.z - 1.2)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addBathFlowers(on root: SCNNode) {
        if root.childNode(withName: "htBathFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathFlowers"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let f = GeometryKit3D.birdBathExpandFlower(index: i)
            let a = Float(i) * (.pi / 2)
            f.position = SCNVector3(p.x - 1.0 + cos(a) * 0.6, 0.08, p.z - 1.2 + sin(a) * 0.6)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addBathSeed(on root: SCNNode) {
        if root.childNode(withName: "htBathSeed", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathSeed"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.birdBathExpandSeed()
        s.position = SCNVector3(p.x - 0.6, 0.05, p.z - 1.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBathBaseStone(on root: SCNNode) {
        if root.childNode(withName: "htBathBaseStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathBaseStone"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.birdBathExpandBaseStone()
        s.position = SCNVector3(p.x - 1.0, 0.05, p.z - 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBathBase(on root: SCNNode) {
        if root.childNode(withName: "htBathBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.birdBathExpandBase()
        b.position = SCNVector3(p.x - 1.0, 0.01, p.z - 1.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBathShadow(on root: SCNNode) {
        if root.childNode(withName: "htBathShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBathShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.birdBathExpandShadow()
        sh.position = SCNVector3(p.x - 1.0, 0.005, p.z - 1.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishBirdBathExpandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
