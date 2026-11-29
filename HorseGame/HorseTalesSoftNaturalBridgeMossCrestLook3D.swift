import SceneKit
import UIKit

/// Soft HT SoftNaturalBridgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNaturalBridgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPueBlooms(on: root)
        addPueStems(on: root)
        addPueLeaves(on: root)
        addPueBees(on: root)
        addPueDew(on: root)
        addPueGrass(on: root)
        addPueButterfly(on: root)
        addPueStone(on: root)
        addPueSoil(on: root)
        addPueCloth(on: root)
        addPueBase(on: root)
        addPueShadow(on: root)
        polishSoftNaturalBridgeMossCrestMaterials(on: root)
    }

    private static func addPueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNaturalBridgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPueStems(on root: SCNNode) {
        if root.childNode(withName: "htPueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNaturalBridgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNaturalBridgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPueBees(on root: SCNNode) {
        if root.childNode(withName: "htPueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNaturalBridgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPueDew(on root: SCNNode) {
        if root.childNode(withName: "htPueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNaturalBridgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPueGrass(on root: SCNNode) {
        if root.childNode(withName: "htPueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNaturalBridgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNaturalBridgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPueStone(on root: SCNNode) {
        if root.childNode(withName: "htPueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNaturalBridgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPueSoil(on root: SCNNode) {
        if root.childNode(withName: "htPueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNaturalBridgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPueCloth(on root: SCNNode) {
        if root.childNode(withName: "htPueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNaturalBridgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPueBase(on root: SCNNode) {
        if root.childNode(withName: "htPueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNaturalBridgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPueShadow(on root: SCNNode) {
        if root.childNode(withName: "htPueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPueShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNaturalBridgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNaturalBridgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
