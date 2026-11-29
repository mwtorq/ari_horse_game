import SceneKit
import UIKit

/// Soft HT SoftCouplingNutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCouplingNutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSMBlooms(on: root)
        addCSMStems(on: root)
        addCSMLeaves(on: root)
        addCSMBees(on: root)
        addCSMDew(on: root)
        addCSMGrass(on: root)
        addCSMButterfly(on: root)
        addCSMStone(on: root)
        addCSMSoil(on: root)
        addCSMCloth(on: root)
        addCSMBase(on: root)
        addCSMShadow(on: root)
        polishSoftCouplingNutMossCrestMaterials(on: root)
    }

    private static func addCSMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCouplingNutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSMStems(on root: SCNNode) {
        if root.childNode(withName: "htCSMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCouplingNutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCouplingNutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSMBees(on root: SCNNode) {
        if root.childNode(withName: "htCSMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCouplingNutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSMDew(on root: SCNNode) {
        if root.childNode(withName: "htCSMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCouplingNutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCouplingNutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCouplingNutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSMStone(on root: SCNNode) {
        if root.childNode(withName: "htCSMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCouplingNutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCouplingNutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCouplingNutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSMBase(on root: SCNNode) {
        if root.childNode(withName: "htCSMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCouplingNutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCouplingNutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCouplingNutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
