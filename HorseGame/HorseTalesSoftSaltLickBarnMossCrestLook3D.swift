import SceneKit
import UIKit

/// Soft HT SoftSaltLickBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltLickBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPYBlooms(on: root)
        addFPYStems(on: root)
        addFPYLeaves(on: root)
        addFPYBees(on: root)
        addFPYDew(on: root)
        addFPYGrass(on: root)
        addFPYButterfly(on: root)
        addFPYStone(on: root)
        addFPYSoil(on: root)
        addFPYCloth(on: root)
        addFPYBase(on: root)
        addFPYShadow(on: root)
        polishSoftSaltLickBarnMossCrestMaterials(on: root)
    }

    private static func addFPYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltLickBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPYStems(on root: SCNNode) {
        if root.childNode(withName: "htFPYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltLickBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltLickBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPYBees(on root: SCNNode) {
        if root.childNode(withName: "htFPYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltLickBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPYDew(on root: SCNNode) {
        if root.childNode(withName: "htFPYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltLickBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltLickBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltLickBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPYStone(on root: SCNNode) {
        if root.childNode(withName: "htFPYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltLickBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaltLickBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaltLickBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPYBase(on root: SCNNode) {
        if root.childNode(withName: "htFPYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaltLickBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaltLickBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltLickBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
