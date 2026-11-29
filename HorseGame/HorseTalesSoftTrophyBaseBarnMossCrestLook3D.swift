import SceneKit
import UIKit

/// Soft HT SoftTrophyBaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyBaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOYBlooms(on: root)
        addIOYStems(on: root)
        addIOYLeaves(on: root)
        addIOYBees(on: root)
        addIOYDew(on: root)
        addIOYGrass(on: root)
        addIOYButterfly(on: root)
        addIOYStone(on: root)
        addIOYSoil(on: root)
        addIOYCloth(on: root)
        addIOYBase(on: root)
        addIOYShadow(on: root)
        polishSoftTrophyBaseBarnMossCrestMaterials(on: root)
    }

    private static func addIOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyBaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOYStems(on root: SCNNode) {
        if root.childNode(withName: "htIOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyBaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyBaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOYBees(on root: SCNNode) {
        if root.childNode(withName: "htIOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyBaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOYDew(on root: SCNNode) {
        if root.childNode(withName: "htIOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyBaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyBaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyBaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOYStone(on root: SCNNode) {
        if root.childNode(withName: "htIOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyBaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophyBaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophyBaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOYBase(on root: SCNNode) {
        if root.childNode(withName: "htIOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophyBaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophyBaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyBaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
