import SceneKit
import UIKit

/// Soft HT SoftHelmetMeshBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetMeshBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDMBlooms(on: root)
        addIDMStems(on: root)
        addIDMLeaves(on: root)
        addIDMBees(on: root)
        addIDMDew(on: root)
        addIDMGrass(on: root)
        addIDMButterfly(on: root)
        addIDMStone(on: root)
        addIDMSoil(on: root)
        addIDMCloth(on: root)
        addIDMBase(on: root)
        addIDMShadow(on: root)
        polishSoftHelmetMeshBarnMossCrestMaterials(on: root)
    }

    private static func addIDMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetMeshBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDMStems(on root: SCNNode) {
        if root.childNode(withName: "htIDMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetMeshBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetMeshBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDMBees(on root: SCNNode) {
        if root.childNode(withName: "htIDMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetMeshBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDMDew(on root: SCNNode) {
        if root.childNode(withName: "htIDMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetMeshBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetMeshBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetMeshBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDMStone(on root: SCNNode) {
        if root.childNode(withName: "htIDMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetMeshBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetMeshBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetMeshBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDMBase(on root: SCNNode) {
        if root.childNode(withName: "htIDMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetMeshBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetMeshBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetMeshBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
