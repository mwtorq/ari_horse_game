import SceneKit
import UIKit

/// Soft HT SoftReceivingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReceivingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJWBlooms(on: root)
        addGJWStems(on: root)
        addGJWLeaves(on: root)
        addGJWBees(on: root)
        addGJWDew(on: root)
        addGJWGrass(on: root)
        addGJWButterfly(on: root)
        addGJWStone(on: root)
        addGJWSoil(on: root)
        addGJWCloth(on: root)
        addGJWBase(on: root)
        addGJWShadow(on: root)
        polishSoftReceivingBarnMossCrestMaterials(on: root)
    }

    private static func addGJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softReceivingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJWStems(on root: SCNNode) {
        if root.childNode(withName: "htGJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softReceivingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softReceivingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJWBees(on root: SCNNode) {
        if root.childNode(withName: "htGJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softReceivingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJWDew(on root: SCNNode) {
        if root.childNode(withName: "htGJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softReceivingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softReceivingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softReceivingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJWStone(on root: SCNNode) {
        if root.childNode(withName: "htGJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softReceivingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReceivingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReceivingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJWBase(on root: SCNNode) {
        if root.childNode(withName: "htGJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReceivingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReceivingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReceivingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
