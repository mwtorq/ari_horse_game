import SceneKit
import UIKit

/// Soft HT SoftSideoatsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideoatsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHbxBlooms(on: root)
        addHbxStems(on: root)
        addHbxLeaves(on: root)
        addHbxBees(on: root)
        addHbxDew(on: root)
        addHbxGrass(on: root)
        addHbxButterfly(on: root)
        addHbxStone(on: root)
        addHbxSoil(on: root)
        addHbxCloth(on: root)
        addHbxBase(on: root)
        addHbxShadow(on: root)
        polishSoftSideoatsMossCrestMaterials(on: root)
    }

    private static func addHbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideoatsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbxStems(on root: SCNNode) {
        if root.childNode(withName: "htHbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideoatsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideoatsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHbxBees(on root: SCNNode) {
        if root.childNode(withName: "htHbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideoatsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbxDew(on root: SCNNode) {
        if root.childNode(withName: "htHbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideoatsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htHbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideoatsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideoatsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbxStone(on root: SCNNode) {
        if root.childNode(withName: "htHbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideoatsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htHbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSideoatsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htHbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSideoatsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbxBase(on root: SCNNode) {
        if root.childNode(withName: "htHbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSideoatsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htHbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSideoatsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideoatsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
