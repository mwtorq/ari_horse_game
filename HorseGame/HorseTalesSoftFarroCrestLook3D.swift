import SceneKit
import UIKit

/// Soft HT SoftFarroCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarroCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGhhBlooms(on: root)
        addGhhStems(on: root)
        addGhhLeaves(on: root)
        addGhhBees(on: root)
        addGhhDew(on: root)
        addGhhGrass(on: root)
        addGhhButterfly(on: root)
        addGhhStone(on: root)
        addGhhSoil(on: root)
        addGhhCloth(on: root)
        addGhhBase(on: root)
        addGhhShadow(on: root)
        polishSoftFarroCrestMaterials(on: root)
    }

    private static func addGhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarroCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhhStems(on root: SCNNode) {
        if root.childNode(withName: "htGhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarroCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarroCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGhhBees(on root: SCNNode) {
        if root.childNode(withName: "htGhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarroCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhhDew(on root: SCNNode) {
        if root.childNode(withName: "htGhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarroCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htGhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarroCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarroCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhhStone(on root: SCNNode) {
        if root.childNode(withName: "htGhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarroCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htGhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarroCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htGhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarroCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhhBase(on root: SCNNode) {
        if root.childNode(withName: "htGhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarroCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htGhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhhShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarroCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarroCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
