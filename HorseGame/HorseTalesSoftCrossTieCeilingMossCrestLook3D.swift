import SceneKit
import UIKit

/// Soft HT SoftCrossTieCeilingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieCeilingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDABlooms(on: root)
        addHDAStems(on: root)
        addHDALeaves(on: root)
        addHDABees(on: root)
        addHDADew(on: root)
        addHDAGrass(on: root)
        addHDAButterfly(on: root)
        addHDAStone(on: root)
        addHDASoil(on: root)
        addHDACloth(on: root)
        addHDABase(on: root)
        addHDAShadow(on: root)
        polishSoftCrossTieCeilingMossCrestMaterials(on: root)
    }

    private static func addHDABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieCeilingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDAStems(on root: SCNNode) {
        if root.childNode(withName: "htHDAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieCeilingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieCeilingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDABees(on root: SCNNode) {
        if root.childNode(withName: "htHDABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieCeilingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDADew(on root: SCNNode) {
        if root.childNode(withName: "htHDADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieCeilingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieCeilingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieCeilingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDAStone(on root: SCNNode) {
        if root.childNode(withName: "htHDAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieCeilingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDASoil(on root: SCNNode) {
        if root.childNode(withName: "htHDASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieCeilingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDACloth(on root: SCNNode) {
        if root.childNode(withName: "htHDACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieCeilingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDABase(on root: SCNNode) {
        if root.childNode(withName: "htHDABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieCeilingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieCeilingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieCeilingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
