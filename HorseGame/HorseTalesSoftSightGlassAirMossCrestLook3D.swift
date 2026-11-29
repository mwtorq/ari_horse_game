import SceneKit
import UIKit

/// Soft HT SoftSightGlassAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSightGlassAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMHBlooms(on: root)
        addEMHStems(on: root)
        addEMHLeaves(on: root)
        addEMHBees(on: root)
        addEMHDew(on: root)
        addEMHGrass(on: root)
        addEMHButterfly(on: root)
        addEMHStone(on: root)
        addEMHSoil(on: root)
        addEMHCloth(on: root)
        addEMHBase(on: root)
        addEMHShadow(on: root)
        polishSoftSightGlassAirMossCrestMaterials(on: root)
    }

    private static func addEMHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSightGlassAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMHStems(on root: SCNNode) {
        if root.childNode(withName: "htEMHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSightGlassAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSightGlassAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMHBees(on root: SCNNode) {
        if root.childNode(withName: "htEMHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSightGlassAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMHDew(on root: SCNNode) {
        if root.childNode(withName: "htEMHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSightGlassAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSightGlassAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSightGlassAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMHStone(on root: SCNNode) {
        if root.childNode(withName: "htEMHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSightGlassAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSightGlassAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSightGlassAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMHBase(on root: SCNNode) {
        if root.childNode(withName: "htEMHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSightGlassAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSightGlassAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSightGlassAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
