import SceneKit
import UIKit

/// Soft HT SoftCompassPlaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompassPlaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCNBlooms(on: root)
        addDCNStems(on: root)
        addDCNLeaves(on: root)
        addDCNBees(on: root)
        addDCNDew(on: root)
        addDCNGrass(on: root)
        addDCNButterfly(on: root)
        addDCNStone(on: root)
        addDCNSoil(on: root)
        addDCNCloth(on: root)
        addDCNBase(on: root)
        addDCNShadow(on: root)
        polishSoftCompassPlaneMossCrestMaterials(on: root)
    }

    private static func addDCNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompassPlaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCNStems(on root: SCNNode) {
        if root.childNode(withName: "htDCNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompassPlaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompassPlaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCNBees(on root: SCNNode) {
        if root.childNode(withName: "htDCNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompassPlaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCNDew(on root: SCNNode) {
        if root.childNode(withName: "htDCNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompassPlaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompassPlaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompassPlaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCNStone(on root: SCNNode) {
        if root.childNode(withName: "htDCNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompassPlaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompassPlaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompassPlaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCNBase(on root: SCNNode) {
        if root.childNode(withName: "htDCNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompassPlaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCNShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompassPlaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompassPlaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
