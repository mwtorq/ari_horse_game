import SceneKit
import UIKit

/// Soft HT SoftEyeClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFSBlooms(on: root)
        addKFSStems(on: root)
        addKFSLeaves(on: root)
        addKFSBees(on: root)
        addKFSDew(on: root)
        addKFSGrass(on: root)
        addKFSButterfly(on: root)
        addKFSStone(on: root)
        addKFSSoil(on: root)
        addKFSCloth(on: root)
        addKFSBase(on: root)
        addKFSShadow(on: root)
        polishSoftEyeClipBarnMossCrestMaterials(on: root)
    }

    private static func addKFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFSStems(on root: SCNNode) {
        if root.childNode(withName: "htKFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFSBees(on root: SCNNode) {
        if root.childNode(withName: "htKFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFSDew(on root: SCNNode) {
        if root.childNode(withName: "htKFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFSStone(on root: SCNNode) {
        if root.childNode(withName: "htKFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFSBase(on root: SCNNode) {
        if root.childNode(withName: "htKFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
