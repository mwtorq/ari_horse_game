import SceneKit
import UIKit

/// Soft HT SoftRutabaga accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRutabagaLook3D {

    static func applyAll(on root: SCNNode) {
        addRtbBlooms(on: root)
        addRtbStems(on: root)
        addRtbLeaves(on: root)
        addRtbBees(on: root)
        addRtbDew(on: root)
        addRtbGrass(on: root)
        addRtbButterfly(on: root)
        addRtbStone(on: root)
        addRtbSoil(on: root)
        addRtbCloth(on: root)
        addRtbBase(on: root)
        addRtbShadow(on: root)
        polishSoftRutabagaMaterials(on: root)
    }

    private static func addRtbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRtbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRutabagaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtbStems(on root: SCNNode) {
        if root.childNode(withName: "htRtbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRutabagaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRtbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRutabagaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRtbBees(on root: SCNNode) {
        if root.childNode(withName: "htRtbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRutabagaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtbDew(on root: SCNNode) {
        if root.childNode(withName: "htRtbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRutabagaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRtbGrass(on root: SCNNode) {
        if root.childNode(withName: "htRtbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRutabagaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRtbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRtbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRutabagaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtbStone(on root: SCNNode) {
        if root.childNode(withName: "htRtbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRutabagaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtbSoil(on root: SCNNode) {
        if root.childNode(withName: "htRtbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRutabagaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtbCloth(on root: SCNNode) {
        if root.childNode(withName: "htRtbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRutabagaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtbBase(on root: SCNNode) {
        if root.childNode(withName: "htRtbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRutabagaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtbShadow(on root: SCNNode) {
        if root.childNode(withName: "htRtbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRutabagaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRutabagaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
