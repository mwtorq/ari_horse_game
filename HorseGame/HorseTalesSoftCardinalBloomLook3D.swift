import SceneKit
import UIKit

/// Soft HT SoftCardinalBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCdbBlooms(on: root)
        addCdbStems(on: root)
        addCdbLeaves(on: root)
        addCdbBees(on: root)
        addCdbDew(on: root)
        addCdbGrass(on: root)
        addCdbButterfly(on: root)
        addCdbStone(on: root)
        addCdbSoil(on: root)
        addCdbCloth(on: root)
        addCdbBase(on: root)
        addCdbShadow(on: root)
        polishSoftCardinalBloomMaterials(on: root)
    }

    private static func addCdbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCdbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdbStems(on root: SCNNode) {
        if root.childNode(withName: "htCdbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCdbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCdbBees(on root: SCNNode) {
        if root.childNode(withName: "htCdbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdbDew(on root: SCNNode) {
        if root.childNode(withName: "htCdbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCdbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCdbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCdbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCdbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdbStone(on root: SCNNode) {
        if root.childNode(withName: "htCdbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCdbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCdbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdbBase(on root: SCNNode) {
        if root.childNode(withName: "htCdbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCdbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
