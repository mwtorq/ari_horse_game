import SceneKit
import UIKit

/// Soft HT SoftSwitchgrassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwitchgrassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEbxBlooms(on: root)
        addEbxStems(on: root)
        addEbxLeaves(on: root)
        addEbxBees(on: root)
        addEbxDew(on: root)
        addEbxGrass(on: root)
        addEbxButterfly(on: root)
        addEbxStone(on: root)
        addEbxSoil(on: root)
        addEbxCloth(on: root)
        addEbxBase(on: root)
        addEbxShadow(on: root)
        polishSoftSwitchgrassMossCrestMaterials(on: root)
    }

    private static func addEbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwitchgrassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbxStems(on root: SCNNode) {
        if root.childNode(withName: "htEbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwitchgrassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwitchgrassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEbxBees(on root: SCNNode) {
        if root.childNode(withName: "htEbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwitchgrassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbxDew(on root: SCNNode) {
        if root.childNode(withName: "htEbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwitchgrassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htEbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwitchgrassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwitchgrassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbxStone(on root: SCNNode) {
        if root.childNode(withName: "htEbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwitchgrassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htEbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchgrassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htEbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchgrassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbxBase(on root: SCNNode) {
        if root.childNode(withName: "htEbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchgrassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htEbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbxShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchgrassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwitchgrassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
