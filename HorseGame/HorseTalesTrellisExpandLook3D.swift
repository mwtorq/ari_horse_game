import SceneKit
import UIKit

/// Soft HT TrellisExpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTrellisExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addTrellisFrame(on: root)
        addTrellisVines(on: root)
        addTrellisLeaves(on: root)
        addTrellisBlooms(on: root)
        addTrellisPot(on: root)
        addTrellisSoil(on: root)
        addTrellisStakes(on: root)
        addTrellisTwine(on: root)
        addTrellisBasket(on: root)
        addTrellisCloth(on: root)
        addTrellisBase(on: root)
        addTrellisShadow(on: root)
        polishTrellisExpandMaterials(on: root)
    }

    private static func addTrellisFrame(on root: SCNNode) {
        if root.childNode(withName: "htTrellisFrame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisFrame"
        let p = WorldCoords3D.place(.frankGarden)
        let f = GeometryKit3D.trellisExpandFrame()
        f.position = SCNVector3(p.x - 0.8, 0.0, p.z - 0.6)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addTrellisVines(on root: SCNNode) {
        if root.childNode(withName: "htTrellisVines", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisVines"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let v = GeometryKit3D.trellisExpandVine(index: i)
            v.position = SCNVector3(p.x - 1.0 + Float(i) * 0.15, 0.4 + Float(i % 3) * 0.1, p.z - 0.55)
            group.addChildNode(v)
        }
        root.addChildNode(group)
    }

    private static func addTrellisLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrellisLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<6 {
            let l = GeometryKit3D.trellisExpandLeaf(index: i)
            l.position = SCNVector3(p.x - 1.0 + Float(i) * 0.12, 0.7 + Float(i % 2) * 0.15, p.z - 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addTrellisBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrellisBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let b = GeometryKit3D.trellisExpandBloom(index: i)
            b.position = SCNVector3(p.x - 0.95 + Float(i) * 0.15, 0.9, p.z - 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addTrellisPot(on root: SCNNode) {
        if root.childNode(withName: "htTrellisPot", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisPot"
        let p = WorldCoords3D.place(.frankGarden)
        let pot = GeometryKit3D.trellisExpandPot()
        pot.position = SCNVector3(p.x - 0.8, 0.12, p.z - 0.6)
        group.addChildNode(pot)
        root.addChildNode(group)
    }

    private static func addTrellisSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrellisSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.trellisExpandSoil()
        s.position = SCNVector3(p.x - 0.8, 0.22, p.z - 0.6)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addTrellisStakes(on root: SCNNode) {
        if root.childNode(withName: "htTrellisStakes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisStakes"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let s = GeometryKit3D.trellisExpandStake(index: i)
            s.position = SCNVector3(p.x - 1.1 + Float(i) * 0.6, 0.3, p.z - 0.7)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addTrellisTwine(on root: SCNNode) {
        if root.childNode(withName: "htTrellisTwine", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisTwine"
        let p = WorldCoords3D.place(.frankGarden)
        let t = GeometryKit3D.trellisExpandTwine()
        t.position = SCNVector3(p.x - 0.9, 0.6, p.z - 0.55)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addTrellisBasket(on root: SCNNode) {
        if root.childNode(withName: "htTrellisBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisBasket"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.trellisExpandBasket()
        b.position = SCNVector3(p.x - 0.5, 0.1, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTrellisCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrellisCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.trellisExpandCloth()
        c.position = SCNVector3(p.x - 0.8, 0.05, p.z - 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addTrellisBase(on root: SCNNode) {
        if root.childNode(withName: "htTrellisBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.trellisExpandBase()
        b.position = SCNVector3(p.x - 0.8, 0.01, p.z - 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTrellisShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrellisShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrellisShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.trellisExpandShadow()
        sh.position = SCNVector3(p.x - 0.8, 0.005, p.z - 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishTrellisExpandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
