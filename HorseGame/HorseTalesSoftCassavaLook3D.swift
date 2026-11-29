import SceneKit
import UIKit

/// Soft HT SoftCassava accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCassavaLook3D {

    static func applyAll(on root: SCNNode) {
        addCsvBlooms(on: root)
        addCsvStems(on: root)
        addCsvLeaves(on: root)
        addCsvBees(on: root)
        addCsvDew(on: root)
        addCsvGrass(on: root)
        addCsvButterfly(on: root)
        addCsvStone(on: root)
        addCsvSoil(on: root)
        addCsvCloth(on: root)
        addCsvBase(on: root)
        addCsvShadow(on: root)
        polishSoftCassavaMaterials(on: root)
    }

    private static func addCsvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCsvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCassavaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsvStems(on root: SCNNode) {
        if root.childNode(withName: "htCsvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCassavaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCsvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCsvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCassavaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCsvBees(on root: SCNNode) {
        if root.childNode(withName: "htCsvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCassavaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsvDew(on root: SCNNode) {
        if root.childNode(withName: "htCsvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCassavaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCsvGrass(on root: SCNNode) {
        if root.childNode(withName: "htCsvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCassavaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCsvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCsvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCassavaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsvStone(on root: SCNNode) {
        if root.childNode(withName: "htCsvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCassavaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCsvSoil(on root: SCNNode) {
        if root.childNode(withName: "htCsvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCassavaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsvCloth(on root: SCNNode) {
        if root.childNode(withName: "htCsvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCassavaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsvBase(on root: SCNNode) {
        if root.childNode(withName: "htCsvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCassavaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsvShadow(on root: SCNNode) {
        if root.childNode(withName: "htCsvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCassavaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCassavaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
