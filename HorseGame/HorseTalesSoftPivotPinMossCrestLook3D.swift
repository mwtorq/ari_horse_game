import SceneKit
import UIKit

/// Soft HT SoftPivotPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPivotPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQNBlooms(on: root)
        addCQNStems(on: root)
        addCQNLeaves(on: root)
        addCQNBees(on: root)
        addCQNDew(on: root)
        addCQNGrass(on: root)
        addCQNButterfly(on: root)
        addCQNStone(on: root)
        addCQNSoil(on: root)
        addCQNCloth(on: root)
        addCQNBase(on: root)
        addCQNShadow(on: root)
        polishSoftPivotPinMossCrestMaterials(on: root)
    }

    private static func addCQNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPivotPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQNStems(on root: SCNNode) {
        if root.childNode(withName: "htCQNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPivotPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPivotPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQNBees(on root: SCNNode) {
        if root.childNode(withName: "htCQNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPivotPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQNDew(on root: SCNNode) {
        if root.childNode(withName: "htCQNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPivotPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPivotPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPivotPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQNStone(on root: SCNNode) {
        if root.childNode(withName: "htCQNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPivotPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPivotPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPivotPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQNBase(on root: SCNNode) {
        if root.childNode(withName: "htCQNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPivotPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQNShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPivotPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPivotPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
