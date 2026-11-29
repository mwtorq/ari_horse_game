import SceneKit
import UIKit

/// Soft HT SoftEchinaceaPurpureaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEchinaceaPurpureaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEpuBlooms(on: root)
        addEpuStems(on: root)
        addEpuLeaves(on: root)
        addEpuBees(on: root)
        addEpuDew(on: root)
        addEpuGrass(on: root)
        addEpuButterfly(on: root)
        addEpuStone(on: root)
        addEpuSoil(on: root)
        addEpuCloth(on: root)
        addEpuBase(on: root)
        addEpuShadow(on: root)
        polishSoftEchinaceaPurpureaCrestMaterials(on: root)
    }

    private static func addEpuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEpuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEchinaceaPurpureaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEpuStems(on root: SCNNode) {
        if root.childNode(withName: "htEpuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEchinaceaPurpureaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEpuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEpuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEchinaceaPurpureaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEpuBees(on root: SCNNode) {
        if root.childNode(withName: "htEpuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEchinaceaPurpureaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEpuDew(on root: SCNNode) {
        if root.childNode(withName: "htEpuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEchinaceaPurpureaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEpuGrass(on root: SCNNode) {
        if root.childNode(withName: "htEpuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEchinaceaPurpureaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEpuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEpuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEchinaceaPurpureaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEpuStone(on root: SCNNode) {
        if root.childNode(withName: "htEpuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEchinaceaPurpureaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEpuSoil(on root: SCNNode) {
        if root.childNode(withName: "htEpuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEchinaceaPurpureaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEpuCloth(on root: SCNNode) {
        if root.childNode(withName: "htEpuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEchinaceaPurpureaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEpuBase(on root: SCNNode) {
        if root.childNode(withName: "htEpuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEchinaceaPurpureaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEpuShadow(on root: SCNNode) {
        if root.childNode(withName: "htEpuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpuShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEchinaceaPurpureaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEchinaceaPurpureaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
