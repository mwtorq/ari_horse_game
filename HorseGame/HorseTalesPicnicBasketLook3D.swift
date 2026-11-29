import SceneKit
import UIKit

/// Soft HT picnic basket accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPicnicBasketLook3D {

    static func applyAll(on root: SCNNode) {
        addBasket(on: root)
        addLid(on: root)
        addHandle(on: root)
        addCloth(on: root)
        addFood(on: root)
        addBottle(on: root)
        addPlates(on: root)
        addBlanket(on: root)
        addAnt(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishPicnicBasketMaterials(on: root)
    }

    private static func addBasket(on root: SCNNode) {
        if root.childNode(withName: "htPicnicBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicBasket"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.picnicBasketBody()
        b.position = SCNVector3(p.x + 1.0, 0, p.z - 1.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addLid(on root: SCNNode) {
        if root.childNode(withName: "htPicnicLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicLid"
        let p = WorldCoords3D.place(.wildMeadow)
        let l = GeometryKit3D.picnicBasketLid()
        l.position = SCNVector3(p.x + 1.0, 0.4, p.z - 1.5)
        l.eulerAngles.x = -0.4
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addHandle(on root: SCNNode) {
        if root.childNode(withName: "htPicnicHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicHandle"
        let p = WorldCoords3D.place(.wildMeadow)
        let h = GeometryKit3D.picnicBasketHandle()
        h.position = SCNVector3(p.x + 1.0, 0.45, p.z - 1.5)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addCloth(on root: SCNNode) {
        if root.childNode(withName: "htPicnicCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.picnicBasketCloth()
        c.position = SCNVector3(p.x + 1.0, 0.35, p.z - 1.5)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addFood(on root: SCNNode) {
        if root.childNode(withName: "htPicnicFood", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicFood"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let f = GeometryKit3D.picnicBasketFood(index: i)
            f.position = SCNVector3(p.x + 0.8 + Float(i) * 0.15, 0.15, p.z - 1.35)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addBottle(on root: SCNNode) {
        if root.childNode(withName: "htPicnicBottle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicBottle"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.picnicBasketBottle()
        b.position = SCNVector3(p.x + 1.3, 0.15, p.z - 1.35)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addPlates(on root: SCNNode) {
        if root.childNode(withName: "htPicnicPlates", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicPlates"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let pl = GeometryKit3D.picnicBasketPlate(index: i)
            pl.position = SCNVector3(p.x + 0.6 + Float(i) * 0.35, 0.03, p.z - 1.7)
            group.addChildNode(pl)
        }
        root.addChildNode(group)
    }

    private static func addBlanket(on root: SCNNode) {
        if root.childNode(withName: "htPicnicBlanket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicBlanket"
        let p = WorldCoords3D.place(.wildMeadow)
        let bl = GeometryKit3D.picnicBasketBlanket()
        bl.position = SCNVector3(p.x + 1.0, 0.02, p.z - 1.5)
        group.addChildNode(bl); root.addChildNode(group)
    }

    private static func addAnt(on root: SCNNode) {
        if root.childNode(withName: "htPicnicAnt", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicAnt"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let a = GeometryKit3D.picnicBasketAnt(index: i)
            a.position = SCNVector3(p.x + 0.7 + Float(i) * 0.2, 0.04, p.z - 1.4)
            group.addChildNode(a)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htPicnicPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicPath"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let s = GeometryKit3D.picnicBasketPath(index: i)
            s.position = SCNVector3(p.x + 0.6 + Float(i) * 0.4, 0, p.z - 1.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htPicnicBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.picnicBasketBase()
        b.position = SCNVector3(p.x + 1.0, 0, p.z - 1.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htPicnicShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPicnicShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.picnicBasketShadow()
        s.position = SCNVector3(p.x + 1.0, 0.01, p.z - 1.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishPicnicBasketMaterials(on root: SCNNode) {
        let prefixes = ["htPicnic"]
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
