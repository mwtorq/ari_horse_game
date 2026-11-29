import SceneKit
import UIKit

/// Soft HT SoftWrenHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWrenHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPtaBlooms(on: root)
        addPtaStems(on: root)
        addPtaLeaves(on: root)
        addPtaBees(on: root)
        addPtaDew(on: root)
        addPtaGrass(on: root)
        addPtaButterfly(on: root)
        addPtaStone(on: root)
        addPtaSoil(on: root)
        addPtaCloth(on: root)
        addPtaBase(on: root)
        addPtaShadow(on: root)
        polishSoftWrenHouseMossCrestMaterials(on: root)
    }

    private static func addPtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWrenHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtaStems(on root: SCNNode) {
        if root.childNode(withName: "htPtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWrenHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWrenHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPtaBees(on root: SCNNode) {
        if root.childNode(withName: "htPtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWrenHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtaDew(on root: SCNNode) {
        if root.childNode(withName: "htPtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWrenHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htPtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWrenHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWrenHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtaStone(on root: SCNNode) {
        if root.childNode(withName: "htPtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWrenHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htPtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWrenHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htPtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWrenHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtaBase(on root: SCNNode) {
        if root.childNode(withName: "htPtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWrenHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htPtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWrenHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWrenHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
