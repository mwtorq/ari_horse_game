import SceneKit
import UIKit

/// Soft HT SoftEmblemSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUBBlooms(on: root)
        addJUBStems(on: root)
        addJUBLeaves(on: root)
        addJUBBees(on: root)
        addJUBDew(on: root)
        addJUBGrass(on: root)
        addJUBButterfly(on: root)
        addJUBStone(on: root)
        addJUBSoil(on: root)
        addJUBCloth(on: root)
        addJUBBase(on: root)
        addJUBShadow(on: root)
        polishSoftEmblemSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJUBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUBStems(on root: SCNNode) {
        if root.childNode(withName: "htJUBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUBBees(on root: SCNNode) {
        if root.childNode(withName: "htJUBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUBDew(on root: SCNNode) {
        if root.childNode(withName: "htJUBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUBStone(on root: SCNNode) {
        if root.childNode(withName: "htJUBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUBBase(on root: SCNNode) {
        if root.childNode(withName: "htJUBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
