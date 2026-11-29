import SceneKit
import UIKit

/// Soft HT SoftStickRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStickRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNHBlooms(on: root)
        addGNHStems(on: root)
        addGNHLeaves(on: root)
        addGNHBees(on: root)
        addGNHDew(on: root)
        addGNHGrass(on: root)
        addGNHButterfly(on: root)
        addGNHStone(on: root)
        addGNHSoil(on: root)
        addGNHCloth(on: root)
        addGNHBase(on: root)
        addGNHShadow(on: root)
        polishSoftStickRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGNHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStickRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNHStems(on root: SCNNode) {
        if root.childNode(withName: "htGNHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStickRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStickRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNHBees(on root: SCNNode) {
        if root.childNode(withName: "htGNHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStickRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNHDew(on root: SCNNode) {
        if root.childNode(withName: "htGNHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStickRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStickRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStickRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNHStone(on root: SCNNode) {
        if root.childNode(withName: "htGNHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStickRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStickRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStickRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNHBase(on root: SCNNode) {
        if root.childNode(withName: "htGNHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStickRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStickRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStickRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
