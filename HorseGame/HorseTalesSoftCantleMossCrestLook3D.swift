import SceneKit
import UIKit

/// Soft HT SoftCantleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCantleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTjwBlooms(on: root)
        addTjwStems(on: root)
        addTjwLeaves(on: root)
        addTjwBees(on: root)
        addTjwDew(on: root)
        addTjwGrass(on: root)
        addTjwButterfly(on: root)
        addTjwStone(on: root)
        addTjwSoil(on: root)
        addTjwCloth(on: root)
        addTjwBase(on: root)
        addTjwShadow(on: root)
        polishSoftCantleMossCrestMaterials(on: root)
    }

    private static func addTjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCantleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTjwStems(on root: SCNNode) {
        if root.childNode(withName: "htTjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCantleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCantleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTjwBees(on root: SCNNode) {
        if root.childNode(withName: "htTjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCantleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTjwDew(on root: SCNNode) {
        if root.childNode(withName: "htTjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCantleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htTjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCantleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCantleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTjwStone(on root: SCNNode) {
        if root.childNode(withName: "htTjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCantleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htTjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCantleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htTjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCantleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTjwBase(on root: SCNNode) {
        if root.childNode(withName: "htTjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCantleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htTjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCantleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCantleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
