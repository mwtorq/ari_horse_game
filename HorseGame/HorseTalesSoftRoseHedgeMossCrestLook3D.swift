import SceneKit
import UIKit

/// Soft HT SoftRoseHedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoseHedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAODBlooms(on: root)
        addAODStems(on: root)
        addAODLeaves(on: root)
        addAODBees(on: root)
        addAODDew(on: root)
        addAODGrass(on: root)
        addAODButterfly(on: root)
        addAODStone(on: root)
        addAODSoil(on: root)
        addAODCloth(on: root)
        addAODBase(on: root)
        addAODShadow(on: root)
        polishSoftRoseHedgeMossCrestMaterials(on: root)
    }

    private static func addAODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoseHedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAODStems(on root: SCNNode) {
        if root.childNode(withName: "htAODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoseHedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoseHedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAODBees(on root: SCNNode) {
        if root.childNode(withName: "htAODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoseHedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAODDew(on root: SCNNode) {
        if root.childNode(withName: "htAODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoseHedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAODGrass(on root: SCNNode) {
        if root.childNode(withName: "htAODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoseHedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoseHedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAODStone(on root: SCNNode) {
        if root.childNode(withName: "htAODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoseHedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAODSoil(on root: SCNNode) {
        if root.childNode(withName: "htAODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoseHedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAODCloth(on root: SCNNode) {
        if root.childNode(withName: "htAODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoseHedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAODBase(on root: SCNNode) {
        if root.childNode(withName: "htAODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoseHedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAODShadow(on root: SCNNode) {
        if root.childNode(withName: "htAODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAODShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoseHedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoseHedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
