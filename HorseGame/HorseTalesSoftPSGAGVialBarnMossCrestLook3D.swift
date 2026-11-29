import SceneKit
import UIKit

/// Soft HT SoftPSGAGVialBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPSGAGVialBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHWBlooms(on: root)
        addGHWStems(on: root)
        addGHWLeaves(on: root)
        addGHWBees(on: root)
        addGHWDew(on: root)
        addGHWGrass(on: root)
        addGHWButterfly(on: root)
        addGHWStone(on: root)
        addGHWSoil(on: root)
        addGHWCloth(on: root)
        addGHWBase(on: root)
        addGHWShadow(on: root)
        polishSoftPSGAGVialBarnMossCrestMaterials(on: root)
    }

    private static func addGHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPSGAGVialBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHWStems(on root: SCNNode) {
        if root.childNode(withName: "htGHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPSGAGVialBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPSGAGVialBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHWBees(on root: SCNNode) {
        if root.childNode(withName: "htGHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPSGAGVialBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHWDew(on root: SCNNode) {
        if root.childNode(withName: "htGHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPSGAGVialBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPSGAGVialBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPSGAGVialBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHWStone(on root: SCNNode) {
        if root.childNode(withName: "htGHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPSGAGVialBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPSGAGVialBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPSGAGVialBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHWBase(on root: SCNNode) {
        if root.childNode(withName: "htGHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPSGAGVialBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPSGAGVialBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPSGAGVialBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
