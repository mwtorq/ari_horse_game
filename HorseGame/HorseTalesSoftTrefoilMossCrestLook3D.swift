import SceneKit
import UIKit

/// Soft HT SoftTrefoilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrefoilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAkxBlooms(on: root)
        addAkxStems(on: root)
        addAkxLeaves(on: root)
        addAkxBees(on: root)
        addAkxDew(on: root)
        addAkxGrass(on: root)
        addAkxButterfly(on: root)
        addAkxStone(on: root)
        addAkxSoil(on: root)
        addAkxCloth(on: root)
        addAkxBase(on: root)
        addAkxShadow(on: root)
        polishSoftTrefoilMossCrestMaterials(on: root)
    }

    private static func addAkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrefoilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkxStems(on root: SCNNode) {
        if root.childNode(withName: "htAkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrefoilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrefoilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAkxBees(on root: SCNNode) {
        if root.childNode(withName: "htAkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrefoilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkxDew(on root: SCNNode) {
        if root.childNode(withName: "htAkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrefoilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htAkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrefoilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrefoilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkxStone(on root: SCNNode) {
        if root.childNode(withName: "htAkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrefoilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htAkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrefoilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htAkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrefoilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkxBase(on root: SCNNode) {
        if root.childNode(withName: "htAkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrefoilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htAkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkxShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrefoilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrefoilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
