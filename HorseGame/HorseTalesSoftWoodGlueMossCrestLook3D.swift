import SceneKit
import UIKit

/// Soft HT SoftWoodGlueMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodGlueMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFSBlooms(on: root)
        addDFSStems(on: root)
        addDFSLeaves(on: root)
        addDFSBees(on: root)
        addDFSDew(on: root)
        addDFSGrass(on: root)
        addDFSButterfly(on: root)
        addDFSStone(on: root)
        addDFSSoil(on: root)
        addDFSCloth(on: root)
        addDFSBase(on: root)
        addDFSShadow(on: root)
        polishSoftWoodGlueMossCrestMaterials(on: root)
    }

    private static func addDFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodGlueMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFSStems(on root: SCNNode) {
        if root.childNode(withName: "htDFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodGlueMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodGlueMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFSBees(on root: SCNNode) {
        if root.childNode(withName: "htDFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodGlueMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFSDew(on root: SCNNode) {
        if root.childNode(withName: "htDFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodGlueMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodGlueMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodGlueMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFSStone(on root: SCNNode) {
        if root.childNode(withName: "htDFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodGlueMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWoodGlueMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWoodGlueMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFSBase(on root: SCNNode) {
        if root.childNode(withName: "htDFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWoodGlueMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWoodGlueMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodGlueMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
