import SceneKit
import UIKit

/// Soft HT SoftCrownBandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownBandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGYBlooms(on: root)
        addJGYStems(on: root)
        addJGYLeaves(on: root)
        addJGYBees(on: root)
        addJGYDew(on: root)
        addJGYGrass(on: root)
        addJGYButterfly(on: root)
        addJGYStone(on: root)
        addJGYSoil(on: root)
        addJGYCloth(on: root)
        addJGYBase(on: root)
        addJGYShadow(on: root)
        polishSoftCrownBandBarnMossCrestMaterials(on: root)
    }

    private static func addJGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownBandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGYStems(on root: SCNNode) {
        if root.childNode(withName: "htJGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownBandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownBandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGYBees(on root: SCNNode) {
        if root.childNode(withName: "htJGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownBandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGYDew(on root: SCNNode) {
        if root.childNode(withName: "htJGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownBandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownBandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownBandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGYStone(on root: SCNNode) {
        if root.childNode(withName: "htJGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownBandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownBandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownBandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGYBase(on root: SCNNode) {
        if root.childNode(withName: "htJGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownBandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownBandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownBandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
