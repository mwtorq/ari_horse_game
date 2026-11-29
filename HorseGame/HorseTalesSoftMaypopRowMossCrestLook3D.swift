import SceneKit
import UIKit

/// Soft HT SoftMaypopRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaypopRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMDBlooms(on: root)
        addAMDStems(on: root)
        addAMDLeaves(on: root)
        addAMDBees(on: root)
        addAMDDew(on: root)
        addAMDGrass(on: root)
        addAMDButterfly(on: root)
        addAMDStone(on: root)
        addAMDSoil(on: root)
        addAMDCloth(on: root)
        addAMDBase(on: root)
        addAMDShadow(on: root)
        polishSoftMaypopRowMossCrestMaterials(on: root)
    }

    private static func addAMDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaypopRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMDStems(on root: SCNNode) {
        if root.childNode(withName: "htAMDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaypopRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaypopRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMDBees(on root: SCNNode) {
        if root.childNode(withName: "htAMDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaypopRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMDDew(on root: SCNNode) {
        if root.childNode(withName: "htAMDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaypopRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaypopRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaypopRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMDStone(on root: SCNNode) {
        if root.childNode(withName: "htAMDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaypopRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaypopRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaypopRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMDBase(on root: SCNNode) {
        if root.childNode(withName: "htAMDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaypopRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaypopRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaypopRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
