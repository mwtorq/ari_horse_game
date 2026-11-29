import SceneKit
import UIKit

/// Soft HT SoftChickweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickweedLook3D {

    static func applyAll(on root: SCNNode) {
        addCkwBlooms(on: root)
        addCkwStems(on: root)
        addCkwLeaves(on: root)
        addCkwBees(on: root)
        addCkwDew(on: root)
        addCkwGrass(on: root)
        addCkwButterfly(on: root)
        addCkwStone(on: root)
        addCkwSoil(on: root)
        addCkwCloth(on: root)
        addCkwBase(on: root)
        addCkwShadow(on: root)
        polishSoftChickweedMaterials(on: root)
    }

    private static func addCkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkwStems(on root: SCNNode) {
        if root.childNode(withName: "htCkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCkwBees(on root: SCNNode) {
        if root.childNode(withName: "htCkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkwDew(on root: SCNNode) {
        if root.childNode(withName: "htCkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htCkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkwStone(on root: SCNNode) {
        if root.childNode(withName: "htCkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htCkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChickweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htCkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChickweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkwBase(on root: SCNNode) {
        if root.childNode(withName: "htCkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChickweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htCkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChickweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
