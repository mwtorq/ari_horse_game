import SceneKit
import UIKit

/// Soft HT SoftGarbanzoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGarbanzoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACABlooms(on: root)
        addACAStems(on: root)
        addACALeaves(on: root)
        addACABees(on: root)
        addACADew(on: root)
        addACAGrass(on: root)
        addACAButterfly(on: root)
        addACAStone(on: root)
        addACASoil(on: root)
        addACACloth(on: root)
        addACABase(on: root)
        addACAShadow(on: root)
        polishSoftGarbanzoMossCrestMaterials(on: root)
    }

    private static func addACABlooms(on root: SCNNode) {
        if root.childNode(withName: "htACABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGarbanzoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACAStems(on root: SCNNode) {
        if root.childNode(withName: "htACAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGarbanzoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACALeaves(on root: SCNNode) {
        if root.childNode(withName: "htACALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGarbanzoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACABees(on root: SCNNode) {
        if root.childNode(withName: "htACABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGarbanzoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACADew(on root: SCNNode) {
        if root.childNode(withName: "htACADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGarbanzoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACAGrass(on root: SCNNode) {
        if root.childNode(withName: "htACAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGarbanzoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGarbanzoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACAStone(on root: SCNNode) {
        if root.childNode(withName: "htACAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGarbanzoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACASoil(on root: SCNNode) {
        if root.childNode(withName: "htACASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGarbanzoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACACloth(on root: SCNNode) {
        if root.childNode(withName: "htACACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGarbanzoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACABase(on root: SCNNode) {
        if root.childNode(withName: "htACABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGarbanzoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACAShadow(on root: SCNNode) {
        if root.childNode(withName: "htACAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGarbanzoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGarbanzoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
