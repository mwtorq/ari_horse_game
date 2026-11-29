import SceneKit
import UIKit

/// Soft HT SoftAlsikeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlsikeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXkxBlooms(on: root)
        addXkxStems(on: root)
        addXkxLeaves(on: root)
        addXkxBees(on: root)
        addXkxDew(on: root)
        addXkxGrass(on: root)
        addXkxButterfly(on: root)
        addXkxStone(on: root)
        addXkxSoil(on: root)
        addXkxCloth(on: root)
        addXkxBase(on: root)
        addXkxShadow(on: root)
        polishSoftAlsikeMossCrestMaterials(on: root)
    }

    private static func addXkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlsikeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkxStems(on root: SCNNode) {
        if root.childNode(withName: "htXkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlsikeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlsikeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXkxBees(on root: SCNNode) {
        if root.childNode(withName: "htXkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlsikeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkxDew(on root: SCNNode) {
        if root.childNode(withName: "htXkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlsikeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htXkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlsikeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlsikeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkxStone(on root: SCNNode) {
        if root.childNode(withName: "htXkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlsikeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htXkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAlsikeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htXkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAlsikeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkxBase(on root: SCNNode) {
        if root.childNode(withName: "htXkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAlsikeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htXkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAlsikeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlsikeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
