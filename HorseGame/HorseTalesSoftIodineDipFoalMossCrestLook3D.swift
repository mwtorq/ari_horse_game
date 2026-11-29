import SceneKit
import UIKit

/// Soft HT SoftIodineDipFoalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIodineDipFoalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCMBlooms(on: root)
        addGCMStems(on: root)
        addGCMLeaves(on: root)
        addGCMBees(on: root)
        addGCMDew(on: root)
        addGCMGrass(on: root)
        addGCMButterfly(on: root)
        addGCMStone(on: root)
        addGCMSoil(on: root)
        addGCMCloth(on: root)
        addGCMBase(on: root)
        addGCMShadow(on: root)
        polishSoftIodineDipFoalMossCrestMaterials(on: root)
    }

    private static func addGCMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softIodineDipFoalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCMStems(on root: SCNNode) {
        if root.childNode(withName: "htGCMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softIodineDipFoalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softIodineDipFoalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCMBees(on root: SCNNode) {
        if root.childNode(withName: "htGCMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softIodineDipFoalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCMDew(on root: SCNNode) {
        if root.childNode(withName: "htGCMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softIodineDipFoalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softIodineDipFoalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softIodineDipFoalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCMStone(on root: SCNNode) {
        if root.childNode(withName: "htGCMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softIodineDipFoalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIodineDipFoalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIodineDipFoalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCMBase(on root: SCNNode) {
        if root.childNode(withName: "htGCMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIodineDipFoalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIodineDipFoalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIodineDipFoalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
