import SceneKit
import UIKit

/// Soft HT SoftAmphicarpaeaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmphicarpaeaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABFBlooms(on: root)
        addABFStems(on: root)
        addABFLeaves(on: root)
        addABFBees(on: root)
        addABFDew(on: root)
        addABFGrass(on: root)
        addABFButterfly(on: root)
        addABFStone(on: root)
        addABFSoil(on: root)
        addABFCloth(on: root)
        addABFBase(on: root)
        addABFShadow(on: root)
        polishSoftAmphicarpaeaMossCrestMaterials(on: root)
    }

    private static func addABFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmphicarpaeaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABFStems(on root: SCNNode) {
        if root.childNode(withName: "htABFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmphicarpaeaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmphicarpaeaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABFBees(on root: SCNNode) {
        if root.childNode(withName: "htABFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmphicarpaeaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABFDew(on root: SCNNode) {
        if root.childNode(withName: "htABFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmphicarpaeaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABFGrass(on root: SCNNode) {
        if root.childNode(withName: "htABFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmphicarpaeaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmphicarpaeaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABFStone(on root: SCNNode) {
        if root.childNode(withName: "htABFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmphicarpaeaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABFSoil(on root: SCNNode) {
        if root.childNode(withName: "htABFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAmphicarpaeaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABFCloth(on root: SCNNode) {
        if root.childNode(withName: "htABFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAmphicarpaeaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABFBase(on root: SCNNode) {
        if root.childNode(withName: "htABFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAmphicarpaeaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABFShadow(on root: SCNNode) {
        if root.childNode(withName: "htABFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAmphicarpaeaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmphicarpaeaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
