import SceneKit
import UIKit

/// Soft HT SoftWaterPailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterPailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAmkBlooms(on: root)
        addAmkStems(on: root)
        addAmkLeaves(on: root)
        addAmkBees(on: root)
        addAmkDew(on: root)
        addAmkGrass(on: root)
        addAmkButterfly(on: root)
        addAmkStone(on: root)
        addAmkSoil(on: root)
        addAmkCloth(on: root)
        addAmkBase(on: root)
        addAmkShadow(on: root)
        polishSoftWaterPailMossCrestMaterials(on: root)
    }

    private static func addAmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterPailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmkStems(on root: SCNNode) {
        if root.childNode(withName: "htAmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterPailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterPailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAmkBees(on root: SCNNode) {
        if root.childNode(withName: "htAmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterPailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmkDew(on root: SCNNode) {
        if root.childNode(withName: "htAmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterPailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htAmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterPailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterPailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmkStone(on root: SCNNode) {
        if root.childNode(withName: "htAmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterPailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htAmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterPailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htAmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterPailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmkBase(on root: SCNNode) {
        if root.childNode(withName: "htAmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterPailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htAmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterPailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterPailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
