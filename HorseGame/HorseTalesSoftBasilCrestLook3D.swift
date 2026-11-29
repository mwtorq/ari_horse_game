import SceneKit
import UIKit

/// Soft HT SoftBasilCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasilCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBauBlooms(on: root)
        addBauStems(on: root)
        addBauLeaves(on: root)
        addBauBees(on: root)
        addBauDew(on: root)
        addBauGrass(on: root)
        addBauButterfly(on: root)
        addBauStone(on: root)
        addBauSoil(on: root)
        addBauCloth(on: root)
        addBauBase(on: root)
        addBauShadow(on: root)
        polishSoftBasilCrestMaterials(on: root)
    }

    private static func addBauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasilCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBauStems(on root: SCNNode) {
        if root.childNode(withName: "htBauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasilCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasilCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBauBees(on root: SCNNode) {
        if root.childNode(withName: "htBauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasilCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBauDew(on root: SCNNode) {
        if root.childNode(withName: "htBauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasilCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBauGrass(on root: SCNNode) {
        if root.childNode(withName: "htBauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasilCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasilCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBauStone(on root: SCNNode) {
        if root.childNode(withName: "htBauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasilCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBauSoil(on root: SCNNode) {
        if root.childNode(withName: "htBauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBasilCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBauCloth(on root: SCNNode) {
        if root.childNode(withName: "htBauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBasilCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBauBase(on root: SCNNode) {
        if root.childNode(withName: "htBauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBasilCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBauShadow(on root: SCNNode) {
        if root.childNode(withName: "htBauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBauShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBasilCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasilCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
