import SceneKit
import UIKit

/// Soft HT SoftCrossTieRopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieRopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCRBlooms(on: root)
        addHCRStems(on: root)
        addHCRLeaves(on: root)
        addHCRBees(on: root)
        addHCRDew(on: root)
        addHCRGrass(on: root)
        addHCRButterfly(on: root)
        addHCRStone(on: root)
        addHCRSoil(on: root)
        addHCRCloth(on: root)
        addHCRBase(on: root)
        addHCRShadow(on: root)
        polishSoftCrossTieRopeMossCrestMaterials(on: root)
    }

    private static func addHCRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieRopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCRStems(on root: SCNNode) {
        if root.childNode(withName: "htHCRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieRopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieRopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCRBees(on root: SCNNode) {
        if root.childNode(withName: "htHCRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieRopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCRDew(on root: SCNNode) {
        if root.childNode(withName: "htHCRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieRopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieRopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieRopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCRStone(on root: SCNNode) {
        if root.childNode(withName: "htHCRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieRopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieRopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieRopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCRBase(on root: SCNNode) {
        if root.childNode(withName: "htHCRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieRopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieRopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieRopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
