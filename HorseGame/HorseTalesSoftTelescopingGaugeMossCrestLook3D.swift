import SceneKit
import UIKit

/// Soft HT SoftTelescopingGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTelescopingGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFSBlooms(on: root)
        addEFSStems(on: root)
        addEFSLeaves(on: root)
        addEFSBees(on: root)
        addEFSDew(on: root)
        addEFSGrass(on: root)
        addEFSButterfly(on: root)
        addEFSStone(on: root)
        addEFSSoil(on: root)
        addEFSCloth(on: root)
        addEFSBase(on: root)
        addEFSShadow(on: root)
        polishSoftTelescopingGaugeMossCrestMaterials(on: root)
    }

    private static func addEFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTelescopingGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFSStems(on root: SCNNode) {
        if root.childNode(withName: "htEFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTelescopingGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTelescopingGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFSBees(on root: SCNNode) {
        if root.childNode(withName: "htEFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTelescopingGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFSDew(on root: SCNNode) {
        if root.childNode(withName: "htEFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTelescopingGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTelescopingGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTelescopingGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFSStone(on root: SCNNode) {
        if root.childNode(withName: "htEFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTelescopingGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTelescopingGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTelescopingGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFSBase(on root: SCNNode) {
        if root.childNode(withName: "htEFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTelescopingGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTelescopingGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTelescopingGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
