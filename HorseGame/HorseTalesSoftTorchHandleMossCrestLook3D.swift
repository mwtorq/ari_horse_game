import SceneKit
import UIKit

/// Soft HT SoftTorchHandleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTorchHandleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXBBlooms(on: root)
        addEXBStems(on: root)
        addEXBLeaves(on: root)
        addEXBBees(on: root)
        addEXBDew(on: root)
        addEXBGrass(on: root)
        addEXBButterfly(on: root)
        addEXBStone(on: root)
        addEXBSoil(on: root)
        addEXBCloth(on: root)
        addEXBBase(on: root)
        addEXBShadow(on: root)
        polishSoftTorchHandleMossCrestMaterials(on: root)
    }

    private static func addEXBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTorchHandleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXBStems(on root: SCNNode) {
        if root.childNode(withName: "htEXBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTorchHandleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTorchHandleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXBBees(on root: SCNNode) {
        if root.childNode(withName: "htEXBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTorchHandleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXBDew(on root: SCNNode) {
        if root.childNode(withName: "htEXBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTorchHandleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTorchHandleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTorchHandleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXBStone(on root: SCNNode) {
        if root.childNode(withName: "htEXBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTorchHandleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTorchHandleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTorchHandleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXBBase(on root: SCNNode) {
        if root.childNode(withName: "htEXBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTorchHandleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTorchHandleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTorchHandleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
