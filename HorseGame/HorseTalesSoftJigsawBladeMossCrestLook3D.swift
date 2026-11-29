import SceneKit
import UIKit

/// Soft HT SoftJigsawBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJigsawBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDFBlooms(on: root)
        addDDFStems(on: root)
        addDDFLeaves(on: root)
        addDDFBees(on: root)
        addDDFDew(on: root)
        addDDFGrass(on: root)
        addDDFButterfly(on: root)
        addDDFStone(on: root)
        addDDFSoil(on: root)
        addDDFCloth(on: root)
        addDDFBase(on: root)
        addDDFShadow(on: root)
        polishSoftJigsawBladeMossCrestMaterials(on: root)
    }

    private static func addDDFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJigsawBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDFStems(on root: SCNNode) {
        if root.childNode(withName: "htDDFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJigsawBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJigsawBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDFBees(on root: SCNNode) {
        if root.childNode(withName: "htDDFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJigsawBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDFDew(on root: SCNNode) {
        if root.childNode(withName: "htDDFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJigsawBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJigsawBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJigsawBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDFStone(on root: SCNNode) {
        if root.childNode(withName: "htDDFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJigsawBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJigsawBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJigsawBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDFBase(on root: SCNNode) {
        if root.childNode(withName: "htDDFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJigsawBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJigsawBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJigsawBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
