import SceneKit
import UIKit

/// Soft HT SoftWashRackSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFHBlooms(on: root)
        addHFHStems(on: root)
        addHFHLeaves(on: root)
        addHFHBees(on: root)
        addHFHDew(on: root)
        addHFHGrass(on: root)
        addHFHButterfly(on: root)
        addHFHStone(on: root)
        addHFHSoil(on: root)
        addHFHCloth(on: root)
        addHFHBase(on: root)
        addHFHShadow(on: root)
        polishSoftWashRackSpongeMossCrestMaterials(on: root)
    }

    private static func addHFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFHStems(on root: SCNNode) {
        if root.childNode(withName: "htHFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFHBees(on root: SCNNode) {
        if root.childNode(withName: "htHFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFHDew(on root: SCNNode) {
        if root.childNode(withName: "htHFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFHStone(on root: SCNNode) {
        if root.childNode(withName: "htHFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFHBase(on root: SCNNode) {
        if root.childNode(withName: "htHFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
