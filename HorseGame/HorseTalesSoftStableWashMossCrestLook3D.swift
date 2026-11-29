import SceneKit
import UIKit

/// Soft HT SoftStableWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRHBlooms(on: root)
        addGRHStems(on: root)
        addGRHLeaves(on: root)
        addGRHBees(on: root)
        addGRHDew(on: root)
        addGRHGrass(on: root)
        addGRHButterfly(on: root)
        addGRHStone(on: root)
        addGRHSoil(on: root)
        addGRHCloth(on: root)
        addGRHBase(on: root)
        addGRHShadow(on: root)
        polishSoftStableWashMossCrestMaterials(on: root)
    }

    private static func addGRHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRHStems(on root: SCNNode) {
        if root.childNode(withName: "htGRHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRHBees(on root: SCNNode) {
        if root.childNode(withName: "htGRHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRHDew(on root: SCNNode) {
        if root.childNode(withName: "htGRHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRHStone(on root: SCNNode) {
        if root.childNode(withName: "htGRHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRHBase(on root: SCNNode) {
        if root.childNode(withName: "htGRHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
