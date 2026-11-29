import SceneKit
import UIKit

/// Soft HT SoftTurnipRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurnipRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIWBlooms(on: root)
        addAIWStems(on: root)
        addAIWLeaves(on: root)
        addAIWBees(on: root)
        addAIWDew(on: root)
        addAIWGrass(on: root)
        addAIWButterfly(on: root)
        addAIWStone(on: root)
        addAIWSoil(on: root)
        addAIWCloth(on: root)
        addAIWBase(on: root)
        addAIWShadow(on: root)
        polishSoftTurnipRowMossCrestMaterials(on: root)
    }

    private static func addAIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurnipRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIWStems(on root: SCNNode) {
        if root.childNode(withName: "htAIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurnipRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurnipRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIWBees(on root: SCNNode) {
        if root.childNode(withName: "htAIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurnipRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIWDew(on root: SCNNode) {
        if root.childNode(withName: "htAIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurnipRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurnipRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurnipRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIWStone(on root: SCNNode) {
        if root.childNode(withName: "htAIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurnipRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTurnipRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTurnipRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIWBase(on root: SCNNode) {
        if root.childNode(withName: "htAIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTurnipRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTurnipRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurnipRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
