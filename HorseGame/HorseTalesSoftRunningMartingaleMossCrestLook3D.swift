import SceneKit
import UIKit

/// Soft HT SoftRunningMartingaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRunningMartingaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVXBlooms(on: root)
        addAVXStems(on: root)
        addAVXLeaves(on: root)
        addAVXBees(on: root)
        addAVXDew(on: root)
        addAVXGrass(on: root)
        addAVXButterfly(on: root)
        addAVXStone(on: root)
        addAVXSoil(on: root)
        addAVXCloth(on: root)
        addAVXBase(on: root)
        addAVXShadow(on: root)
        polishSoftRunningMartingaleMossCrestMaterials(on: root)
    }

    private static func addAVXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRunningMartingaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVXStems(on root: SCNNode) {
        if root.childNode(withName: "htAVXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRunningMartingaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRunningMartingaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVXBees(on root: SCNNode) {
        if root.childNode(withName: "htAVXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRunningMartingaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVXDew(on root: SCNNode) {
        if root.childNode(withName: "htAVXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRunningMartingaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRunningMartingaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRunningMartingaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVXStone(on root: SCNNode) {
        if root.childNode(withName: "htAVXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRunningMartingaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRunningMartingaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRunningMartingaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVXBase(on root: SCNNode) {
        if root.childNode(withName: "htAVXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRunningMartingaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRunningMartingaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRunningMartingaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
