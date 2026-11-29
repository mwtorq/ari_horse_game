import SceneKit
import UIKit

/// Soft HT SoftEggbuttMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEggbuttMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWWBlooms(on: root)
        addAWWStems(on: root)
        addAWWLeaves(on: root)
        addAWWBees(on: root)
        addAWWDew(on: root)
        addAWWGrass(on: root)
        addAWWButterfly(on: root)
        addAWWStone(on: root)
        addAWWSoil(on: root)
        addAWWCloth(on: root)
        addAWWBase(on: root)
        addAWWShadow(on: root)
        polishSoftEggbuttMossCrestMaterials(on: root)
    }

    private static func addAWWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEggbuttMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWWStems(on root: SCNNode) {
        if root.childNode(withName: "htAWWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEggbuttMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEggbuttMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWWBees(on root: SCNNode) {
        if root.childNode(withName: "htAWWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEggbuttMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWWDew(on root: SCNNode) {
        if root.childNode(withName: "htAWWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEggbuttMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEggbuttMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEggbuttMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWWStone(on root: SCNNode) {
        if root.childNode(withName: "htAWWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEggbuttMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEggbuttMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEggbuttMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWWBase(on root: SCNNode) {
        if root.childNode(withName: "htAWWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEggbuttMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEggbuttMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEggbuttMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
