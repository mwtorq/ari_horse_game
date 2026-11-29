import SceneKit
import UIKit

/// Soft HT SoftWaterFrostFreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterFrostFreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXQBlooms(on: root)
        addGXQStems(on: root)
        addGXQLeaves(on: root)
        addGXQBees(on: root)
        addGXQDew(on: root)
        addGXQGrass(on: root)
        addGXQButterfly(on: root)
        addGXQStone(on: root)
        addGXQSoil(on: root)
        addGXQCloth(on: root)
        addGXQBase(on: root)
        addGXQShadow(on: root)
        polishSoftWaterFrostFreeMossCrestMaterials(on: root)
    }

    private static func addGXQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterFrostFreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXQStems(on root: SCNNode) {
        if root.childNode(withName: "htGXQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterFrostFreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterFrostFreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXQBees(on root: SCNNode) {
        if root.childNode(withName: "htGXQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterFrostFreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXQDew(on root: SCNNode) {
        if root.childNode(withName: "htGXQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterFrostFreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterFrostFreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterFrostFreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXQStone(on root: SCNNode) {
        if root.childNode(withName: "htGXQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterFrostFreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterFrostFreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterFrostFreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXQBase(on root: SCNNode) {
        if root.childNode(withName: "htGXQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterFrostFreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterFrostFreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterFrostFreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
