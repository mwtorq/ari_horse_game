import SceneKit
import UIKit

/// Soft HT SoftRoundPenLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBYBlooms(on: root)
        addHBYStems(on: root)
        addHBYLeaves(on: root)
        addHBYBees(on: root)
        addHBYDew(on: root)
        addHBYGrass(on: root)
        addHBYButterfly(on: root)
        addHBYStone(on: root)
        addHBYSoil(on: root)
        addHBYCloth(on: root)
        addHBYBase(on: root)
        addHBYShadow(on: root)
        polishSoftRoundPenLightMossCrestMaterials(on: root)
    }

    private static func addHBYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBYStems(on root: SCNNode) {
        if root.childNode(withName: "htHBYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBYBees(on root: SCNNode) {
        if root.childNode(withName: "htHBYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBYDew(on root: SCNNode) {
        if root.childNode(withName: "htHBYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBYStone(on root: SCNNode) {
        if root.childNode(withName: "htHBYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBYBase(on root: SCNNode) {
        if root.childNode(withName: "htHBYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
