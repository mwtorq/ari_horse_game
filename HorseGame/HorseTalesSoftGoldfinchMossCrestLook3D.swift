import SceneKit
import UIKit

/// Soft HT SoftGoldfinchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldfinchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEtaBlooms(on: root)
        addEtaStems(on: root)
        addEtaLeaves(on: root)
        addEtaBees(on: root)
        addEtaDew(on: root)
        addEtaGrass(on: root)
        addEtaButterfly(on: root)
        addEtaStone(on: root)
        addEtaSoil(on: root)
        addEtaCloth(on: root)
        addEtaBase(on: root)
        addEtaShadow(on: root)
        polishSoftGoldfinchMossCrestMaterials(on: root)
    }

    private static func addEtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldfinchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtaStems(on root: SCNNode) {
        if root.childNode(withName: "htEtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldfinchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldfinchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEtaBees(on root: SCNNode) {
        if root.childNode(withName: "htEtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldfinchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtaDew(on root: SCNNode) {
        if root.childNode(withName: "htEtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldfinchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htEtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldfinchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldfinchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtaStone(on root: SCNNode) {
        if root.childNode(withName: "htEtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldfinchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htEtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGoldfinchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htEtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGoldfinchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtaBase(on root: SCNNode) {
        if root.childNode(withName: "htEtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGoldfinchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htEtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtaShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGoldfinchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldfinchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
