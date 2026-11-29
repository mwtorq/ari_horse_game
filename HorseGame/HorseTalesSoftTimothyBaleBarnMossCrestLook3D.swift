import SceneKit
import UIKit

/// Soft HT SoftTimothyBaleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTimothyBaleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPMBlooms(on: root)
        addFPMStems(on: root)
        addFPMLeaves(on: root)
        addFPMBees(on: root)
        addFPMDew(on: root)
        addFPMGrass(on: root)
        addFPMButterfly(on: root)
        addFPMStone(on: root)
        addFPMSoil(on: root)
        addFPMCloth(on: root)
        addFPMBase(on: root)
        addFPMShadow(on: root)
        polishSoftTimothyBaleBarnMossCrestMaterials(on: root)
    }

    private static func addFPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTimothyBaleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPMStems(on root: SCNNode) {
        if root.childNode(withName: "htFPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTimothyBaleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTimothyBaleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPMBees(on root: SCNNode) {
        if root.childNode(withName: "htFPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTimothyBaleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPMDew(on root: SCNNode) {
        if root.childNode(withName: "htFPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTimothyBaleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTimothyBaleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTimothyBaleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPMStone(on root: SCNNode) {
        if root.childNode(withName: "htFPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTimothyBaleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTimothyBaleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTimothyBaleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPMBase(on root: SCNNode) {
        if root.childNode(withName: "htFPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTimothyBaleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTimothyBaleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTimothyBaleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
