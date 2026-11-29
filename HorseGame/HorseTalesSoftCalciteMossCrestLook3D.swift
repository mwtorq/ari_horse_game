import SceneKit
import UIKit

/// Soft HT SoftCalciteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalciteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQiaBlooms(on: root)
        addQiaStems(on: root)
        addQiaLeaves(on: root)
        addQiaBees(on: root)
        addQiaDew(on: root)
        addQiaGrass(on: root)
        addQiaButterfly(on: root)
        addQiaStone(on: root)
        addQiaSoil(on: root)
        addQiaCloth(on: root)
        addQiaBase(on: root)
        addQiaShadow(on: root)
        polishSoftCalciteMossCrestMaterials(on: root)
    }

    private static func addQiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalciteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQiaStems(on root: SCNNode) {
        if root.childNode(withName: "htQiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalciteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalciteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQiaBees(on root: SCNNode) {
        if root.childNode(withName: "htQiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalciteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQiaDew(on root: SCNNode) {
        if root.childNode(withName: "htQiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalciteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htQiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalciteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalciteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQiaStone(on root: SCNNode) {
        if root.childNode(withName: "htQiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalciteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htQiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalciteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htQiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalciteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQiaBase(on root: SCNNode) {
        if root.childNode(withName: "htQiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalciteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htQiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalciteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalciteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
