import SceneKit
import UIKit

/// Soft HT SoftEnemaBagFoalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnemaBagFoalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCNBlooms(on: root)
        addGCNStems(on: root)
        addGCNLeaves(on: root)
        addGCNBees(on: root)
        addGCNDew(on: root)
        addGCNGrass(on: root)
        addGCNButterfly(on: root)
        addGCNStone(on: root)
        addGCNSoil(on: root)
        addGCNCloth(on: root)
        addGCNBase(on: root)
        addGCNShadow(on: root)
        polishSoftEnemaBagFoalMossCrestMaterials(on: root)
    }

    private static func addGCNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnemaBagFoalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCNStems(on root: SCNNode) {
        if root.childNode(withName: "htGCNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnemaBagFoalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnemaBagFoalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCNBees(on root: SCNNode) {
        if root.childNode(withName: "htGCNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnemaBagFoalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCNDew(on root: SCNNode) {
        if root.childNode(withName: "htGCNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnemaBagFoalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnemaBagFoalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnemaBagFoalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCNStone(on root: SCNNode) {
        if root.childNode(withName: "htGCNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnemaBagFoalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEnemaBagFoalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEnemaBagFoalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCNBase(on root: SCNNode) {
        if root.childNode(withName: "htGCNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEnemaBagFoalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEnemaBagFoalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnemaBagFoalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
