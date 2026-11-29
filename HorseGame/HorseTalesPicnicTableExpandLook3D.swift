import SceneKit
import UIKit

/// Soft HT PicnicTableExpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPicnicTableExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addPicnicTop(on: root)
        addPicnicBenches(on: root)
        addPicnicLegs(on: root)
        addPicnicCloth(on: root)
        addPicnicPlates(on: root)
        addPicnicBasket(on: root)
        addPicnicUmbrella(on: root)
        addPicnicJug(on: root)
        addPicnicFlower(on: root)
        addPicnicNapkin(on: root)
        addPicnicBase(on: root)
        addPicnicShadow(on: root)
        polishPicnicTableExpandMaterials(on: root)
    }

    private static func addPicnicTop(on root: SCNNode) {
        if root.childNode(withName: "htPicnicTop", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicTop"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.picnicTableExpandTop()
        t.position = SCNVector3(p.x + 0.5, 0.75, p.z + 1.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addPicnicBenches(on root: SCNNode) {
        if root.childNode(withName: "htPicnicBenches", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicBenches"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.picnicTableExpandBench(index: i)
            b.position = SCNVector3(p.x + 0.5, 0.4, p.z + 1.5 + Float(i) * 1.0 - 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addPicnicLegs(on root: SCNNode) {
        if root.childNode(withName: "htPicnicLegs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicLegs"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let l = GeometryKit3D.picnicTableExpandLeg(index: i)
            l.position = SCNVector3(p.x + 0.5 + Float(i % 2) * 1.4 - 0.7, 0.35, p.z + 1.5 + Float(i / 2) * 0.6 - 0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addPicnicCloth(on root: SCNNode) {
        if root.childNode(withName: "htPicnicCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.picnicTableExpandCloth()
        c.position = SCNVector3(p.x + 0.5, 0.8, p.z + 1.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPicnicPlates(on root: SCNNode) {
        if root.childNode(withName: "htPicnicPlates", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicPlates"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let pl = GeometryKit3D.picnicTableExpandPlate(index: i)
            pl.position = SCNVector3(p.x + 0.1 + Float(i % 2) * 0.8, 0.85, p.z + 1.3 + Float(i / 2) * 0.4)
            group.addChildNode(pl)
        }
        root.addChildNode(group)
    }

    private static func addPicnicBasket(on root: SCNNode) {
        if root.childNode(withName: "htPicnicBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicBasket"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.picnicTableExpandBasket()
        b.position = SCNVector3(p.x + 0.5, 0.95, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPicnicUmbrella(on root: SCNNode) {
        if root.childNode(withName: "htPicnicUmbrella", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicUmbrella"
        let p = WorldCoords3D.place(.lawn)
        let u = GeometryKit3D.picnicTableExpandUmbrella()
        u.position = SCNVector3(p.x + 0.5, 0.8, p.z + 1.5)
        group.addChildNode(u)
        root.addChildNode(group)
    }

    private static func addPicnicJug(on root: SCNNode) {
        if root.childNode(withName: "htPicnicJug", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicJug"
        let p = WorldCoords3D.place(.lawn)
        let j = GeometryKit3D.picnicTableExpandJug()
        j.position = SCNVector3(p.x + 0.9, 0.95, p.z + 1.35)
        group.addChildNode(j)
        root.addChildNode(group)
    }

    private static func addPicnicFlower(on root: SCNNode) {
        if root.childNode(withName: "htPicnicFlower", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicFlower"
        let p = WorldCoords3D.place(.lawn)
        let f = GeometryKit3D.picnicTableExpandFlower()
        f.position = SCNVector3(p.x + 0.2, 0.88, p.z + 1.55)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addPicnicNapkin(on root: SCNNode) {
        if root.childNode(withName: "htPicnicNapkin", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicNapkin"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.picnicTableExpandNapkin()
        n.position = SCNVector3(p.x + 0.7, 0.85, p.z + 1.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }

    private static func addPicnicBase(on root: SCNNode) {
        if root.childNode(withName: "htPicnicBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.picnicTableExpandBase()
        b.position = SCNVector3(p.x + 0.5, 0.01, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPicnicShadow(on root: SCNNode) {
        if root.childNode(withName: "htPicnicShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.picnicTableExpandShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.005, p.z + 1.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishPicnicTableExpandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
