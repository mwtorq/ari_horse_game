import SceneKit
import UIKit

/// Soft HT SoftLimpetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLimpetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHekBlooms(on: root)
        addHekStems(on: root)
        addHekLeaves(on: root)
        addHekBees(on: root)
        addHekDew(on: root)
        addHekGrass(on: root)
        addHekButterfly(on: root)
        addHekStone(on: root)
        addHekSoil(on: root)
        addHekCloth(on: root)
        addHekBase(on: root)
        addHekShadow(on: root)
        polishSoftLimpetMossCrestMaterials(on: root)
    }

    private static func addHekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLimpetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHekStems(on root: SCNNode) {
        if root.childNode(withName: "htHekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLimpetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLimpetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHekBees(on root: SCNNode) {
        if root.childNode(withName: "htHekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLimpetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHekDew(on root: SCNNode) {
        if root.childNode(withName: "htHekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLimpetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHekGrass(on root: SCNNode) {
        if root.childNode(withName: "htHekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLimpetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLimpetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHekStone(on root: SCNNode) {
        if root.childNode(withName: "htHekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLimpetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHekSoil(on root: SCNNode) {
        if root.childNode(withName: "htHekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimpetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHekCloth(on root: SCNNode) {
        if root.childNode(withName: "htHekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimpetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHekBase(on root: SCNNode) {
        if root.childNode(withName: "htHekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimpetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHekShadow(on root: SCNNode) {
        if root.childNode(withName: "htHekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHekShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLimpetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLimpetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
