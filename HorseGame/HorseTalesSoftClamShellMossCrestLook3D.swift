import SceneKit
import UIKit

/// Soft HT SoftClamShellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClamShellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLFBlooms(on: root)
        addDLFStems(on: root)
        addDLFLeaves(on: root)
        addDLFBees(on: root)
        addDLFDew(on: root)
        addDLFGrass(on: root)
        addDLFButterfly(on: root)
        addDLFStone(on: root)
        addDLFSoil(on: root)
        addDLFCloth(on: root)
        addDLFBase(on: root)
        addDLFShadow(on: root)
        polishSoftClamShellMossCrestMaterials(on: root)
    }

    private static func addDLFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softClamShellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLFStems(on root: SCNNode) {
        if root.childNode(withName: "htDLFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softClamShellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softClamShellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLFBees(on root: SCNNode) {
        if root.childNode(withName: "htDLFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softClamShellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLFDew(on root: SCNNode) {
        if root.childNode(withName: "htDLFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softClamShellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softClamShellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softClamShellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLFStone(on root: SCNNode) {
        if root.childNode(withName: "htDLFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softClamShellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClamShellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClamShellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLFBase(on root: SCNNode) {
        if root.childNode(withName: "htDLFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClamShellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClamShellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClamShellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
