import SceneKit
import UIKit

/// Soft HT SoftShrewMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShrewMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCfpBlooms(on: root)
        addCfpStems(on: root)
        addCfpLeaves(on: root)
        addCfpBees(on: root)
        addCfpDew(on: root)
        addCfpGrass(on: root)
        addCfpButterfly(on: root)
        addCfpStone(on: root)
        addCfpSoil(on: root)
        addCfpCloth(on: root)
        addCfpBase(on: root)
        addCfpShadow(on: root)
        polishSoftShrewMossCrestMaterials(on: root)
    }

    private static func addCfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShrewMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfpStems(on root: SCNNode) {
        if root.childNode(withName: "htCfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShrewMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShrewMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCfpBees(on root: SCNNode) {
        if root.childNode(withName: "htCfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShrewMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfpDew(on root: SCNNode) {
        if root.childNode(withName: "htCfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShrewMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htCfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShrewMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShrewMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfpStone(on root: SCNNode) {
        if root.childNode(withName: "htCfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShrewMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htCfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShrewMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htCfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShrewMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfpBase(on root: SCNNode) {
        if root.childNode(withName: "htCfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShrewMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htCfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfpShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShrewMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShrewMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
