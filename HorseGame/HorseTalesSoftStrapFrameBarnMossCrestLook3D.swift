import SceneKit
import UIKit

/// Soft HT SoftStrapFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOHBlooms(on: root)
        addKOHStems(on: root)
        addKOHLeaves(on: root)
        addKOHBees(on: root)
        addKOHDew(on: root)
        addKOHGrass(on: root)
        addKOHButterfly(on: root)
        addKOHStone(on: root)
        addKOHSoil(on: root)
        addKOHCloth(on: root)
        addKOHBase(on: root)
        addKOHShadow(on: root)
        polishSoftStrapFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOHStems(on root: SCNNode) {
        if root.childNode(withName: "htKOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOHBees(on root: SCNNode) {
        if root.childNode(withName: "htKOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOHDew(on root: SCNNode) {
        if root.childNode(withName: "htKOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOHStone(on root: SCNNode) {
        if root.childNode(withName: "htKOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOHBase(on root: SCNNode) {
        if root.childNode(withName: "htKOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
