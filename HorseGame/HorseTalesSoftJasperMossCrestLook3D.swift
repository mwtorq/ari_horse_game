import SceneKit
import UIKit

/// Soft HT SoftJasperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJasperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTmwBlooms(on: root)
        addTmwStems(on: root)
        addTmwLeaves(on: root)
        addTmwBees(on: root)
        addTmwDew(on: root)
        addTmwGrass(on: root)
        addTmwButterfly(on: root)
        addTmwStone(on: root)
        addTmwSoil(on: root)
        addTmwCloth(on: root)
        addTmwBase(on: root)
        addTmwShadow(on: root)
        polishSoftJasperMossCrestMaterials(on: root)
    }

    private static func addTmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJasperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmwStems(on root: SCNNode) {
        if root.childNode(withName: "htTmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJasperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJasperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTmwBees(on root: SCNNode) {
        if root.childNode(withName: "htTmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJasperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmwDew(on root: SCNNode) {
        if root.childNode(withName: "htTmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJasperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htTmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJasperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJasperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmwStone(on root: SCNNode) {
        if root.childNode(withName: "htTmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJasperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htTmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJasperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htTmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJasperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmwBase(on root: SCNNode) {
        if root.childNode(withName: "htTmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJasperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htTmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmwShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJasperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJasperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
