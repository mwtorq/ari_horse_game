import SceneKit
import UIKit

/// Soft HT SoftWaterproofingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterproofingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFSBlooms(on: root)
        addBFSStems(on: root)
        addBFSLeaves(on: root)
        addBFSBees(on: root)
        addBFSDew(on: root)
        addBFSGrass(on: root)
        addBFSButterfly(on: root)
        addBFSStone(on: root)
        addBFSSoil(on: root)
        addBFSCloth(on: root)
        addBFSBase(on: root)
        addBFSShadow(on: root)
        polishSoftWaterproofingMossCrestMaterials(on: root)
    }

    private static func addBFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterproofingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFSStems(on root: SCNNode) {
        if root.childNode(withName: "htBFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterproofingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterproofingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFSBees(on root: SCNNode) {
        if root.childNode(withName: "htBFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterproofingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFSDew(on root: SCNNode) {
        if root.childNode(withName: "htBFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterproofingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterproofingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterproofingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFSStone(on root: SCNNode) {
        if root.childNode(withName: "htBFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterproofingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterproofingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterproofingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFSBase(on root: SCNNode) {
        if root.childNode(withName: "htBFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterproofingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterproofingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterproofingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
