import SceneKit
import UIKit

/// Soft HT SoftPearBasketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPearBasketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBtiBlooms(on: root)
        addBtiStems(on: root)
        addBtiLeaves(on: root)
        addBtiBees(on: root)
        addBtiDew(on: root)
        addBtiGrass(on: root)
        addBtiButterfly(on: root)
        addBtiStone(on: root)
        addBtiSoil(on: root)
        addBtiCloth(on: root)
        addBtiBase(on: root)
        addBtiShadow(on: root)
        polishSoftPearBasketMossCrestMaterials(on: root)
    }

    private static func addBtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPearBasketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtiStems(on root: SCNNode) {
        if root.childNode(withName: "htBtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPearBasketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPearBasketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBtiBees(on root: SCNNode) {
        if root.childNode(withName: "htBtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPearBasketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtiDew(on root: SCNNode) {
        if root.childNode(withName: "htBtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPearBasketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htBtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPearBasketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPearBasketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtiStone(on root: SCNNode) {
        if root.childNode(withName: "htBtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPearBasketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htBtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPearBasketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htBtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPearBasketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtiBase(on root: SCNNode) {
        if root.childNode(withName: "htBtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPearBasketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htBtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPearBasketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPearBasketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
