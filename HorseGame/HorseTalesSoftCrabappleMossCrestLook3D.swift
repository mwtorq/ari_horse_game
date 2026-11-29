import SceneKit
import UIKit

/// Soft HT SoftCrabappleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrabappleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMlwBlooms(on: root)
        addMlwStems(on: root)
        addMlwLeaves(on: root)
        addMlwBees(on: root)
        addMlwDew(on: root)
        addMlwGrass(on: root)
        addMlwButterfly(on: root)
        addMlwStone(on: root)
        addMlwSoil(on: root)
        addMlwCloth(on: root)
        addMlwBase(on: root)
        addMlwShadow(on: root)
        polishSoftCrabappleMossCrestMaterials(on: root)
    }

    private static func addMlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrabappleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlwStems(on root: SCNNode) {
        if root.childNode(withName: "htMlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrabappleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrabappleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMlwBees(on root: SCNNode) {
        if root.childNode(withName: "htMlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrabappleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlwDew(on root: SCNNode) {
        if root.childNode(withName: "htMlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrabappleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htMlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrabappleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrabappleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlwStone(on root: SCNNode) {
        if root.childNode(withName: "htMlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrabappleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htMlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrabappleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htMlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrabappleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlwBase(on root: SCNNode) {
        if root.childNode(withName: "htMlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrabappleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htMlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrabappleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrabappleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
