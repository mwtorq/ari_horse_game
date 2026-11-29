import SceneKit
import UIKit

/// Soft HT SoftWaterPumpPliersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterPumpPliersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWZBlooms(on: root)
        addCWZStems(on: root)
        addCWZLeaves(on: root)
        addCWZBees(on: root)
        addCWZDew(on: root)
        addCWZGrass(on: root)
        addCWZButterfly(on: root)
        addCWZStone(on: root)
        addCWZSoil(on: root)
        addCWZCloth(on: root)
        addCWZBase(on: root)
        addCWZShadow(on: root)
        polishSoftWaterPumpPliersMossCrestMaterials(on: root)
    }

    private static func addCWZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterPumpPliersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWZStems(on root: SCNNode) {
        if root.childNode(withName: "htCWZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterPumpPliersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterPumpPliersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWZBees(on root: SCNNode) {
        if root.childNode(withName: "htCWZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterPumpPliersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWZDew(on root: SCNNode) {
        if root.childNode(withName: "htCWZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterPumpPliersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterPumpPliersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterPumpPliersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWZStone(on root: SCNNode) {
        if root.childNode(withName: "htCWZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterPumpPliersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterPumpPliersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterPumpPliersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWZBase(on root: SCNNode) {
        if root.childNode(withName: "htCWZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterPumpPliersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterPumpPliersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterPumpPliersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
