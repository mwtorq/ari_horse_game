import SceneKit
import UIKit

/// Soft HT SoftTapaderoCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTapaderoCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVBBlooms(on: root)
        addBVBStems(on: root)
        addBVBLeaves(on: root)
        addBVBBees(on: root)
        addBVBDew(on: root)
        addBVBGrass(on: root)
        addBVBButterfly(on: root)
        addBVBStone(on: root)
        addBVBSoil(on: root)
        addBVBCloth(on: root)
        addBVBBase(on: root)
        addBVBShadow(on: root)
        polishSoftTapaderoCoverMossCrestMaterials(on: root)
    }

    private static func addBVBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTapaderoCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVBStems(on root: SCNNode) {
        if root.childNode(withName: "htBVBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTapaderoCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTapaderoCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVBBees(on root: SCNNode) {
        if root.childNode(withName: "htBVBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTapaderoCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVBDew(on root: SCNNode) {
        if root.childNode(withName: "htBVBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTapaderoCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTapaderoCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTapaderoCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVBStone(on root: SCNNode) {
        if root.childNode(withName: "htBVBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTapaderoCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTapaderoCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTapaderoCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVBBase(on root: SCNNode) {
        if root.childNode(withName: "htBVBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTapaderoCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTapaderoCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTapaderoCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
