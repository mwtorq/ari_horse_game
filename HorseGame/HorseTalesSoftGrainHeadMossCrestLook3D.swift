import SceneKit
import UIKit

/// Soft HT SoftGrainHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVDBlooms(on: root)
        addGVDStems(on: root)
        addGVDLeaves(on: root)
        addGVDBees(on: root)
        addGVDDew(on: root)
        addGVDGrass(on: root)
        addGVDButterfly(on: root)
        addGVDStone(on: root)
        addGVDSoil(on: root)
        addGVDCloth(on: root)
        addGVDBase(on: root)
        addGVDShadow(on: root)
        polishSoftGrainHeadMossCrestMaterials(on: root)
    }

    private static func addGVDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVDStems(on root: SCNNode) {
        if root.childNode(withName: "htGVDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVDBees(on root: SCNNode) {
        if root.childNode(withName: "htGVDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVDDew(on root: SCNNode) {
        if root.childNode(withName: "htGVDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVDStone(on root: SCNNode) {
        if root.childNode(withName: "htGVDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVDBase(on root: SCNNode) {
        if root.childNode(withName: "htGVDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
