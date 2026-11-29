import SceneKit
import UIKit

/// Soft HT SoftPirouetteDiskMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPirouetteDiskMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBABBlooms(on: root)
        addBABStems(on: root)
        addBABLeaves(on: root)
        addBABBees(on: root)
        addBABDew(on: root)
        addBABGrass(on: root)
        addBABButterfly(on: root)
        addBABStone(on: root)
        addBABSoil(on: root)
        addBABCloth(on: root)
        addBABBase(on: root)
        addBABShadow(on: root)
        polishSoftPirouetteDiskMossCrestMaterials(on: root)
    }

    private static func addBABBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBABBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPirouetteDiskMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBABStems(on root: SCNNode) {
        if root.childNode(withName: "htBABStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPirouetteDiskMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBABLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBABLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPirouetteDiskMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBABBees(on root: SCNNode) {
        if root.childNode(withName: "htBABBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPirouetteDiskMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBABDew(on root: SCNNode) {
        if root.childNode(withName: "htBABDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPirouetteDiskMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBABGrass(on root: SCNNode) {
        if root.childNode(withName: "htBABGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPirouetteDiskMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBABButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBABButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPirouetteDiskMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBABStone(on root: SCNNode) {
        if root.childNode(withName: "htBABStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPirouetteDiskMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBABSoil(on root: SCNNode) {
        if root.childNode(withName: "htBABSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPirouetteDiskMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBABCloth(on root: SCNNode) {
        if root.childNode(withName: "htBABCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPirouetteDiskMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBABBase(on root: SCNNode) {
        if root.childNode(withName: "htBABBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPirouetteDiskMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBABShadow(on root: SCNNode) {
        if root.childNode(withName: "htBABShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBABShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPirouetteDiskMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPirouetteDiskMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
