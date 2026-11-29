import SceneKit
import UIKit

/// Soft HT SoftPropaneBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPropaneBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXMBlooms(on: root)
        addEXMStems(on: root)
        addEXMLeaves(on: root)
        addEXMBees(on: root)
        addEXMDew(on: root)
        addEXMGrass(on: root)
        addEXMButterfly(on: root)
        addEXMStone(on: root)
        addEXMSoil(on: root)
        addEXMCloth(on: root)
        addEXMBase(on: root)
        addEXMShadow(on: root)
        polishSoftPropaneBottleMossCrestMaterials(on: root)
    }

    private static func addEXMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPropaneBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXMStems(on root: SCNNode) {
        if root.childNode(withName: "htEXMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPropaneBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPropaneBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXMBees(on root: SCNNode) {
        if root.childNode(withName: "htEXMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPropaneBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXMDew(on root: SCNNode) {
        if root.childNode(withName: "htEXMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPropaneBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPropaneBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPropaneBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXMStone(on root: SCNNode) {
        if root.childNode(withName: "htEXMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPropaneBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPropaneBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPropaneBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXMBase(on root: SCNNode) {
        if root.childNode(withName: "htEXMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPropaneBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPropaneBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPropaneBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
