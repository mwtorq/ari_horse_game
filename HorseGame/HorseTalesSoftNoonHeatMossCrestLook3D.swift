import SceneKit
import UIKit

/// Soft HT SoftNoonHeatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNoonHeatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJatBlooms(on: root)
        addJatStems(on: root)
        addJatLeaves(on: root)
        addJatBees(on: root)
        addJatDew(on: root)
        addJatGrass(on: root)
        addJatButterfly(on: root)
        addJatStone(on: root)
        addJatSoil(on: root)
        addJatCloth(on: root)
        addJatBase(on: root)
        addJatShadow(on: root)
        polishSoftNoonHeatMossCrestMaterials(on: root)
    }

    private static func addJatBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJatBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNoonHeatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJatStems(on root: SCNNode) {
        if root.childNode(withName: "htJatStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNoonHeatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJatLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJatLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNoonHeatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJatBees(on root: SCNNode) {
        if root.childNode(withName: "htJatBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNoonHeatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJatDew(on root: SCNNode) {
        if root.childNode(withName: "htJatDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNoonHeatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJatGrass(on root: SCNNode) {
        if root.childNode(withName: "htJatGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNoonHeatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJatButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJatButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNoonHeatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJatStone(on root: SCNNode) {
        if root.childNode(withName: "htJatStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNoonHeatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJatSoil(on root: SCNNode) {
        if root.childNode(withName: "htJatSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNoonHeatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJatCloth(on root: SCNNode) {
        if root.childNode(withName: "htJatCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNoonHeatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJatBase(on root: SCNNode) {
        if root.childNode(withName: "htJatBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNoonHeatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJatShadow(on root: SCNNode) {
        if root.childNode(withName: "htJatShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJatShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNoonHeatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNoonHeatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
