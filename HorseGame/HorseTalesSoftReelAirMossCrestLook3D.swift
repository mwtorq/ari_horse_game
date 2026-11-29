import SceneKit
import UIKit

/// Soft HT SoftReelAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReelAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELNBlooms(on: root)
        addELNStems(on: root)
        addELNLeaves(on: root)
        addELNBees(on: root)
        addELNDew(on: root)
        addELNGrass(on: root)
        addELNButterfly(on: root)
        addELNStone(on: root)
        addELNSoil(on: root)
        addELNCloth(on: root)
        addELNBase(on: root)
        addELNShadow(on: root)
        polishSoftReelAirMossCrestMaterials(on: root)
    }

    private static func addELNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softReelAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELNStems(on root: SCNNode) {
        if root.childNode(withName: "htELNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softReelAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softReelAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELNBees(on root: SCNNode) {
        if root.childNode(withName: "htELNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softReelAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELNDew(on root: SCNNode) {
        if root.childNode(withName: "htELNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softReelAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELNGrass(on root: SCNNode) {
        if root.childNode(withName: "htELNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softReelAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softReelAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELNStone(on root: SCNNode) {
        if root.childNode(withName: "htELNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softReelAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELNSoil(on root: SCNNode) {
        if root.childNode(withName: "htELNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReelAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELNCloth(on root: SCNNode) {
        if root.childNode(withName: "htELNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReelAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELNBase(on root: SCNNode) {
        if root.childNode(withName: "htELNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReelAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELNShadow(on root: SCNNode) {
        if root.childNode(withName: "htELNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReelAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReelAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
