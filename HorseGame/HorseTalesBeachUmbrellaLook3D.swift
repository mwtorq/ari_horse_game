import SceneKit
import UIKit

/// Soft HT BeachUmbrella accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBeachUmbrellaLook3D {

    static func applyAll(on root: SCNNode) {
        addUmbCanopy(on: root)
        addUmbPole(on: root)
        addUmbStripes(on: root)
        addUmbTowel(on: root)
        addUmbBasket(on: root)
        addUmbBall(on: root)
        addUmbCooler(on: root)
        addUmbFlips(on: root)
        addUmbHat(on: root)
        addUmbCloth(on: root)
        addUmbBase(on: root)
        addUmbShadow(on: root)
        polishBeachUmbrellaMaterials(on: root)
    }

    private static func addUmbCanopy(on root: SCNNode) {
        if root.childNode(withName: "htUmbCanopy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbCanopy"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.beachUmbrellaCanopy()
        c.position = SCNVector3(p.x - 1.0, 1.0, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addUmbPole(on root: SCNNode) {
        if root.childNode(withName: "htUmbPole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbPole"
        let p = WorldCoords3D.place(.beach)
        let p2 = GeometryKit3D.beachUmbrellaPole()
        p2.position = SCNVector3(p.x - 1.0, 0.5, p.z - 0.5)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addUmbStripes(on root: SCNNode) {
        if root.childNode(withName: "htUmbStripes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbStripes"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let s = GeometryKit3D.beachUmbrellaStripe(index: i)
            s.position = SCNVector3(p.x - 1.0, 0.95, p.z - 0.5)
            s.eulerAngles.y = Float(i) * 0.8
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addUmbTowel(on root: SCNNode) {
        if root.childNode(withName: "htUmbTowel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbTowel"
        let p = WorldCoords3D.place(.beach)
        let t = GeometryKit3D.beachUmbrellaTowel()
        t.position = SCNVector3(p.x - 0.7, 0.03, p.z - 0.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addUmbBasket(on root: SCNNode) {
        if root.childNode(withName: "htUmbBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbBasket"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.beachUmbrellaBasket()
        b.position = SCNVector3(p.x - 1.25, 0.12, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addUmbBall(on root: SCNNode) {
        if root.childNode(withName: "htUmbBall", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbBall"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.beachUmbrellaBall()
        b.position = SCNVector3(p.x - 0.5, 0.12, p.z - 0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addUmbCooler(on root: SCNNode) {
        if root.childNode(withName: "htUmbCooler", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbCooler"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.beachUmbrellaCooler()
        c.position = SCNVector3(p.x - 1.2, 0.15, p.z - 0.65)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addUmbFlips(on root: SCNNode) {
        if root.childNode(withName: "htUmbFlips", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbFlips"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let f = GeometryKit3D.beachUmbrellaFlipflop(index: i)
            f.position = SCNVector3(p.x - 0.85 + Float(i) * 0.12, 0.03, p.z - 0.35)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addUmbHat(on root: SCNNode) {
        if root.childNode(withName: "htUmbHat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbHat"
        let p = WorldCoords3D.place(.beach)
        let h = GeometryKit3D.beachUmbrellaHat()
        h.position = SCNVector3(p.x - 0.6, 0.08, p.z - 0.65)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addUmbCloth(on root: SCNNode) {
        if root.childNode(withName: "htUmbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.beachUmbrellaCloth()
        c.position = SCNVector3(p.x - 1.0, 0.04, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addUmbBase(on root: SCNNode) {
        if root.childNode(withName: "htUmbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.beachUmbrellaBase()
        b.position = SCNVector3(p.x - 1.0, 0.01, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addUmbShadow(on root: SCNNode) {
        if root.childNode(withName: "htUmbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmbShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.beachUmbrellaShadow()
        sh.position = SCNVector3(p.x - 1.0, 0.005, p.z - 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishBeachUmbrellaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
