import SceneKit
import UIKit

/// Soft HT SoftMallardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMallardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKtaBlooms(on: root)
        addKtaStems(on: root)
        addKtaLeaves(on: root)
        addKtaBees(on: root)
        addKtaDew(on: root)
        addKtaGrass(on: root)
        addKtaButterfly(on: root)
        addKtaStone(on: root)
        addKtaSoil(on: root)
        addKtaCloth(on: root)
        addKtaBase(on: root)
        addKtaShadow(on: root)
        polishSoftMallardMossCrestMaterials(on: root)
    }

    private static func addKtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMallardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtaStems(on root: SCNNode) {
        if root.childNode(withName: "htKtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMallardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMallardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKtaBees(on root: SCNNode) {
        if root.childNode(withName: "htKtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMallardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtaDew(on root: SCNNode) {
        if root.childNode(withName: "htKtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMallardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htKtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMallardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMallardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtaStone(on root: SCNNode) {
        if root.childNode(withName: "htKtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMallardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htKtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMallardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htKtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMallardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtaBase(on root: SCNNode) {
        if root.childNode(withName: "htKtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMallardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htKtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMallardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMallardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
