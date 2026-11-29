import SceneKit
import UIKit

/// Soft HT SoftRosettePurpleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosettePurpleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRMBlooms(on: root)
        addIRMStems(on: root)
        addIRMLeaves(on: root)
        addIRMBees(on: root)
        addIRMDew(on: root)
        addIRMGrass(on: root)
        addIRMButterfly(on: root)
        addIRMStone(on: root)
        addIRMSoil(on: root)
        addIRMCloth(on: root)
        addIRMBase(on: root)
        addIRMShadow(on: root)
        polishSoftRosettePurpleMossCrestMaterials(on: root)
    }

    private static func addIRMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosettePurpleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRMStems(on root: SCNNode) {
        if root.childNode(withName: "htIRMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosettePurpleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosettePurpleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRMBees(on root: SCNNode) {
        if root.childNode(withName: "htIRMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosettePurpleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRMDew(on root: SCNNode) {
        if root.childNode(withName: "htIRMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosettePurpleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosettePurpleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosettePurpleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRMStone(on root: SCNNode) {
        if root.childNode(withName: "htIRMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosettePurpleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosettePurpleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosettePurpleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRMBase(on root: SCNNode) {
        if root.childNode(withName: "htIRMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosettePurpleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosettePurpleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosettePurpleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
