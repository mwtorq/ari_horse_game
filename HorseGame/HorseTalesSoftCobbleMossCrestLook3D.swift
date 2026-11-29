import SceneKit
import UIKit

/// Soft HT SoftCobbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCobbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUnwBlooms(on: root)
        addUnwStems(on: root)
        addUnwLeaves(on: root)
        addUnwBees(on: root)
        addUnwDew(on: root)
        addUnwGrass(on: root)
        addUnwButterfly(on: root)
        addUnwStone(on: root)
        addUnwSoil(on: root)
        addUnwCloth(on: root)
        addUnwBase(on: root)
        addUnwShadow(on: root)
        polishSoftCobbleMossCrestMaterials(on: root)
    }

    private static func addUnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCobbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUnwStems(on root: SCNNode) {
        if root.childNode(withName: "htUnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCobbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCobbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUnwBees(on root: SCNNode) {
        if root.childNode(withName: "htUnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCobbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUnwDew(on root: SCNNode) {
        if root.childNode(withName: "htUnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCobbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htUnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCobbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCobbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUnwStone(on root: SCNNode) {
        if root.childNode(withName: "htUnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCobbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htUnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htUnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUnwBase(on root: SCNNode) {
        if root.childNode(withName: "htUnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htUnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCobbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
