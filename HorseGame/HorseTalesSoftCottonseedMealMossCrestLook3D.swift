import SceneKit
import UIKit

/// Soft HT SoftCottonseedMealMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCottonseedMealMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQUBlooms(on: root)
        addDQUStems(on: root)
        addDQULeaves(on: root)
        addDQUBees(on: root)
        addDQUDew(on: root)
        addDQUGrass(on: root)
        addDQUButterfly(on: root)
        addDQUStone(on: root)
        addDQUSoil(on: root)
        addDQUCloth(on: root)
        addDQUBase(on: root)
        addDQUShadow(on: root)
        polishSoftCottonseedMealMossCrestMaterials(on: root)
    }

    private static func addDQUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCottonseedMealMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQUStems(on root: SCNNode) {
        if root.childNode(withName: "htDQUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCottonseedMealMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCottonseedMealMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQUBees(on root: SCNNode) {
        if root.childNode(withName: "htDQUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCottonseedMealMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQUDew(on root: SCNNode) {
        if root.childNode(withName: "htDQUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCottonseedMealMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCottonseedMealMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCottonseedMealMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQUStone(on root: SCNNode) {
        if root.childNode(withName: "htDQUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCottonseedMealMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottonseedMealMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottonseedMealMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQUBase(on root: SCNNode) {
        if root.childNode(withName: "htDQUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottonseedMealMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottonseedMealMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCottonseedMealMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
