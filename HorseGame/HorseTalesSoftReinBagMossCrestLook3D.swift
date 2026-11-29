import SceneKit
import UIKit

/// Soft HT SoftReinBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUMBlooms(on: root)
        addHUMStems(on: root)
        addHUMLeaves(on: root)
        addHUMBees(on: root)
        addHUMDew(on: root)
        addHUMGrass(on: root)
        addHUMButterfly(on: root)
        addHUMStone(on: root)
        addHUMSoil(on: root)
        addHUMCloth(on: root)
        addHUMBase(on: root)
        addHUMShadow(on: root)
        polishSoftReinBagMossCrestMaterials(on: root)
    }

    private static func addHUMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUMStems(on root: SCNNode) {
        if root.childNode(withName: "htHUMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUMBees(on root: SCNNode) {
        if root.childNode(withName: "htHUMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUMDew(on root: SCNNode) {
        if root.childNode(withName: "htHUMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUMStone(on root: SCNNode) {
        if root.childNode(withName: "htHUMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUMBase(on root: SCNNode) {
        if root.childNode(withName: "htHUMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
