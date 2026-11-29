import SceneKit
import UIKit

/// Soft HT SoftHawkweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHawkweedLook3D {

    static func applyAll(on root: SCNNode) {
        addHkwBlooms(on: root)
        addHkwStems(on: root)
        addHkwLeaves(on: root)
        addHkwBees(on: root)
        addHkwDew(on: root)
        addHkwGrass(on: root)
        addHkwButterfly(on: root)
        addHkwStone(on: root)
        addHkwSoil(on: root)
        addHkwCloth(on: root)
        addHkwBase(on: root)
        addHkwShadow(on: root)
        polishSoftHawkweedMaterials(on: root)
    }

    private static func addHkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHawkweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHkwStems(on root: SCNNode) {
        if root.childNode(withName: "htHkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHawkweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHawkweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHkwBees(on root: SCNNode) {
        if root.childNode(withName: "htHkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHawkweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHkwDew(on root: SCNNode) {
        if root.childNode(withName: "htHkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHawkweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htHkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHawkweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHawkweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHkwStone(on root: SCNNode) {
        if root.childNode(withName: "htHkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHawkweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htHkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHawkweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htHkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHawkweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHkwBase(on root: SCNNode) {
        if root.childNode(withName: "htHkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHawkweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htHkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHawkweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHawkweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
