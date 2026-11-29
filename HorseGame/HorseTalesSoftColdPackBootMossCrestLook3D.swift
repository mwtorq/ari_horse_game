import SceneKit
import UIKit

/// Soft HT SoftColdPackBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColdPackBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIBBlooms(on: root)
        addCIBStems(on: root)
        addCIBLeaves(on: root)
        addCIBBees(on: root)
        addCIBDew(on: root)
        addCIBGrass(on: root)
        addCIBButterfly(on: root)
        addCIBStone(on: root)
        addCIBSoil(on: root)
        addCIBCloth(on: root)
        addCIBBase(on: root)
        addCIBShadow(on: root)
        polishSoftColdPackBootMossCrestMaterials(on: root)
    }

    private static func addCIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softColdPackBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIBStems(on root: SCNNode) {
        if root.childNode(withName: "htCIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softColdPackBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softColdPackBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIBBees(on root: SCNNode) {
        if root.childNode(withName: "htCIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softColdPackBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIBDew(on root: SCNNode) {
        if root.childNode(withName: "htCIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softColdPackBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softColdPackBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softColdPackBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIBStone(on root: SCNNode) {
        if root.childNode(withName: "htCIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softColdPackBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softColdPackBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softColdPackBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIBBase(on root: SCNNode) {
        if root.childNode(withName: "htCIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softColdPackBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softColdPackBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColdPackBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
