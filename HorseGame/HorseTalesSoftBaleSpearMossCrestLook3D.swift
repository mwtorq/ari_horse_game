import SceneKit
import UIKit

/// Soft HT SoftBaleSpearMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaleSpearMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAYBlooms(on: root)
        addCAYStems(on: root)
        addCAYLeaves(on: root)
        addCAYBees(on: root)
        addCAYDew(on: root)
        addCAYGrass(on: root)
        addCAYButterfly(on: root)
        addCAYStone(on: root)
        addCAYSoil(on: root)
        addCAYCloth(on: root)
        addCAYBase(on: root)
        addCAYShadow(on: root)
        polishSoftBaleSpearMossCrestMaterials(on: root)
    }

    private static func addCAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaleSpearMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAYStems(on root: SCNNode) {
        if root.childNode(withName: "htCAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaleSpearMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaleSpearMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAYBees(on root: SCNNode) {
        if root.childNode(withName: "htCAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaleSpearMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAYDew(on root: SCNNode) {
        if root.childNode(withName: "htCAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaleSpearMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaleSpearMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaleSpearMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAYStone(on root: SCNNode) {
        if root.childNode(withName: "htCAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaleSpearMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBaleSpearMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBaleSpearMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAYBase(on root: SCNNode) {
        if root.childNode(withName: "htCAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBaleSpearMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBaleSpearMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaleSpearMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
