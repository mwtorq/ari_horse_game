import SceneKit
import UIKit

/// Soft HT SoftAniseHyssopCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAniseHyssopCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAhcBlooms(on: root)
        addAhcStems(on: root)
        addAhcLeaves(on: root)
        addAhcBees(on: root)
        addAhcDew(on: root)
        addAhcGrass(on: root)
        addAhcButterfly(on: root)
        addAhcStone(on: root)
        addAhcSoil(on: root)
        addAhcCloth(on: root)
        addAhcBase(on: root)
        addAhcShadow(on: root)
        polishSoftAniseHyssopCrestMaterials(on: root)
    }

    private static func addAhcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAhcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAniseHyssopCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhcStems(on root: SCNNode) {
        if root.childNode(withName: "htAhcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAniseHyssopCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAhcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAniseHyssopCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAhcBees(on root: SCNNode) {
        if root.childNode(withName: "htAhcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAniseHyssopCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhcDew(on root: SCNNode) {
        if root.childNode(withName: "htAhcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAniseHyssopCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAhcGrass(on root: SCNNode) {
        if root.childNode(withName: "htAhcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAniseHyssopCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAhcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAhcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAniseHyssopCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhcStone(on root: SCNNode) {
        if root.childNode(withName: "htAhcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAniseHyssopCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhcSoil(on root: SCNNode) {
        if root.childNode(withName: "htAhcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhcCloth(on root: SCNNode) {
        if root.childNode(withName: "htAhcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhcBase(on root: SCNNode) {
        if root.childNode(withName: "htAhcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhcShadow(on root: SCNNode) {
        if root.childNode(withName: "htAhcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAniseHyssopCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
