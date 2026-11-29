import SceneKit
import UIKit

/// Soft HT SoftGentleRainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGentleRainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQasBlooms(on: root)
        addQasStems(on: root)
        addQasLeaves(on: root)
        addQasBees(on: root)
        addQasDew(on: root)
        addQasGrass(on: root)
        addQasButterfly(on: root)
        addQasStone(on: root)
        addQasSoil(on: root)
        addQasCloth(on: root)
        addQasBase(on: root)
        addQasShadow(on: root)
        polishSoftGentleRainMossCrestMaterials(on: root)
    }

    private static func addQasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGentleRainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQasStems(on root: SCNNode) {
        if root.childNode(withName: "htQasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGentleRainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGentleRainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQasBees(on root: SCNNode) {
        if root.childNode(withName: "htQasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGentleRainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQasDew(on root: SCNNode) {
        if root.childNode(withName: "htQasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGentleRainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQasGrass(on root: SCNNode) {
        if root.childNode(withName: "htQasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGentleRainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGentleRainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQasStone(on root: SCNNode) {
        if root.childNode(withName: "htQasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGentleRainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQasSoil(on root: SCNNode) {
        if root.childNode(withName: "htQasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGentleRainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQasCloth(on root: SCNNode) {
        if root.childNode(withName: "htQasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGentleRainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQasBase(on root: SCNNode) {
        if root.childNode(withName: "htQasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGentleRainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQasShadow(on root: SCNNode) {
        if root.childNode(withName: "htQasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQasShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGentleRainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGentleRainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
