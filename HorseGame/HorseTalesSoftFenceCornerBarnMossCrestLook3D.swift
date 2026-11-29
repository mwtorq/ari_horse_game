import SceneKit
import UIKit

/// Soft HT SoftFenceCornerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceCornerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVMBlooms(on: root)
        addGVMStems(on: root)
        addGVMLeaves(on: root)
        addGVMBees(on: root)
        addGVMDew(on: root)
        addGVMGrass(on: root)
        addGVMButterfly(on: root)
        addGVMStone(on: root)
        addGVMSoil(on: root)
        addGVMCloth(on: root)
        addGVMBase(on: root)
        addGVMShadow(on: root)
        polishSoftFenceCornerBarnMossCrestMaterials(on: root)
    }

    private static func addGVMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceCornerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVMStems(on root: SCNNode) {
        if root.childNode(withName: "htGVMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceCornerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceCornerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVMBees(on root: SCNNode) {
        if root.childNode(withName: "htGVMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceCornerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVMDew(on root: SCNNode) {
        if root.childNode(withName: "htGVMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceCornerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceCornerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceCornerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVMStone(on root: SCNNode) {
        if root.childNode(withName: "htGVMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceCornerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceCornerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceCornerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVMBase(on root: SCNNode) {
        if root.childNode(withName: "htGVMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceCornerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceCornerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceCornerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
