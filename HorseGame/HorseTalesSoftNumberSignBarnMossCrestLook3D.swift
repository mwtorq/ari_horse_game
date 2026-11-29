import SceneKit
import UIKit

/// Soft HT SoftNumberSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMWBlooms(on: root)
        addIMWStems(on: root)
        addIMWLeaves(on: root)
        addIMWBees(on: root)
        addIMWDew(on: root)
        addIMWGrass(on: root)
        addIMWButterfly(on: root)
        addIMWStone(on: root)
        addIMWSoil(on: root)
        addIMWCloth(on: root)
        addIMWBase(on: root)
        addIMWShadow(on: root)
        polishSoftNumberSignBarnMossCrestMaterials(on: root)
    }

    private static func addIMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMWStems(on root: SCNNode) {
        if root.childNode(withName: "htIMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMWBees(on root: SCNNode) {
        if root.childNode(withName: "htIMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMWDew(on root: SCNNode) {
        if root.childNode(withName: "htIMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMWStone(on root: SCNNode) {
        if root.childNode(withName: "htIMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMWBase(on root: SCNNode) {
        if root.childNode(withName: "htIMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
