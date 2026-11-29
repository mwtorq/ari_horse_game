import SceneKit
import UIKit

/// Soft HT SoftShirtSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKMBlooms(on: root)
        addIKMStems(on: root)
        addIKMLeaves(on: root)
        addIKMBees(on: root)
        addIKMDew(on: root)
        addIKMGrass(on: root)
        addIKMButterfly(on: root)
        addIKMStone(on: root)
        addIKMSoil(on: root)
        addIKMCloth(on: root)
        addIKMBase(on: root)
        addIKMShadow(on: root)
        polishSoftShirtSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKMStems(on root: SCNNode) {
        if root.childNode(withName: "htIKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKMBees(on root: SCNNode) {
        if root.childNode(withName: "htIKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKMDew(on root: SCNNode) {
        if root.childNode(withName: "htIKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKMStone(on root: SCNNode) {
        if root.childNode(withName: "htIKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKMBase(on root: SCNNode) {
        if root.childNode(withName: "htIKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
