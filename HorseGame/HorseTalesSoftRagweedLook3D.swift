import SceneKit
import UIKit

/// Soft HT SoftRagweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRagweedLook3D {

    static func applyAll(on root: SCNNode) {
        addRgwBlooms(on: root)
        addRgwStems(on: root)
        addRgwLeaves(on: root)
        addRgwBees(on: root)
        addRgwDew(on: root)
        addRgwGrass(on: root)
        addRgwButterfly(on: root)
        addRgwStone(on: root)
        addRgwSoil(on: root)
        addRgwCloth(on: root)
        addRgwBase(on: root)
        addRgwShadow(on: root)
        polishSoftRagweedMaterials(on: root)
    }

    private static func addRgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRagweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRgwStems(on root: SCNNode) {
        if root.childNode(withName: "htRgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRagweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRagweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRgwBees(on root: SCNNode) {
        if root.childNode(withName: "htRgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRagweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRgwDew(on root: SCNNode) {
        if root.childNode(withName: "htRgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRagweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htRgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRagweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRagweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRgwStone(on root: SCNNode) {
        if root.childNode(withName: "htRgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRagweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htRgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRagweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htRgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRagweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRgwBase(on root: SCNNode) {
        if root.childNode(withName: "htRgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRagweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htRgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRagweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRagweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
