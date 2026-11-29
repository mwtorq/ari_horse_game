import SceneKit
import UIKit

/// Soft HT SoftFennelBulb accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFennelBulbLook3D {

    static func applyAll(on root: SCNNode) {
        addFnbBlooms(on: root)
        addFnbStems(on: root)
        addFnbLeaves(on: root)
        addFnbBees(on: root)
        addFnbDew(on: root)
        addFnbGrass(on: root)
        addFnbButterfly(on: root)
        addFnbStone(on: root)
        addFnbSoil(on: root)
        addFnbCloth(on: root)
        addFnbBase(on: root)
        addFnbShadow(on: root)
        polishSoftFennelBulbMaterials(on: root)
    }

    private static func addFnbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFnbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFennelBulbBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnbStems(on root: SCNNode) {
        if root.childNode(withName: "htFnbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFennelBulbStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFnbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFnbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFennelBulbLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFnbBees(on root: SCNNode) {
        if root.childNode(withName: "htFnbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFennelBulbBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnbDew(on root: SCNNode) {
        if root.childNode(withName: "htFnbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFennelBulbDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFnbGrass(on root: SCNNode) {
        if root.childNode(withName: "htFnbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFennelBulbGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFnbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFnbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFennelBulbButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnbStone(on root: SCNNode) {
        if root.childNode(withName: "htFnbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFennelBulbStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFnbSoil(on root: SCNNode) {
        if root.childNode(withName: "htFnbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelBulbSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnbCloth(on root: SCNNode) {
        if root.childNode(withName: "htFnbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelBulbCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnbBase(on root: SCNNode) {
        if root.childNode(withName: "htFnbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelBulbBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnbShadow(on root: SCNNode) {
        if root.childNode(withName: "htFnbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelBulbShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFennelBulbMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
