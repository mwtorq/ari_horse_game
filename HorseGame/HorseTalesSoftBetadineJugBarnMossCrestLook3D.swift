import SceneKit
import UIKit

/// Soft HT SoftBetadineJugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBetadineJugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFYBlooms(on: root)
        addGFYStems(on: root)
        addGFYLeaves(on: root)
        addGFYBees(on: root)
        addGFYDew(on: root)
        addGFYGrass(on: root)
        addGFYButterfly(on: root)
        addGFYStone(on: root)
        addGFYSoil(on: root)
        addGFYCloth(on: root)
        addGFYBase(on: root)
        addGFYShadow(on: root)
        polishSoftBetadineJugBarnMossCrestMaterials(on: root)
    }

    private static func addGFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBetadineJugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFYStems(on root: SCNNode) {
        if root.childNode(withName: "htGFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBetadineJugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBetadineJugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFYBees(on root: SCNNode) {
        if root.childNode(withName: "htGFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBetadineJugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFYDew(on root: SCNNode) {
        if root.childNode(withName: "htGFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBetadineJugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBetadineJugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBetadineJugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFYStone(on root: SCNNode) {
        if root.childNode(withName: "htGFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBetadineJugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBetadineJugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBetadineJugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFYBase(on root: SCNNode) {
        if root.childNode(withName: "htGFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBetadineJugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBetadineJugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBetadineJugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
