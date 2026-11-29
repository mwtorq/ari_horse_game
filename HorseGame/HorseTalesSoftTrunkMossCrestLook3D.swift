import SceneKit
import UIKit

/// Soft HT SoftTrunkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrunkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTryBlooms(on: root)
        addTryStems(on: root)
        addTryLeaves(on: root)
        addTryBees(on: root)
        addTryDew(on: root)
        addTryGrass(on: root)
        addTryButterfly(on: root)
        addTryStone(on: root)
        addTrySoil(on: root)
        addTryCloth(on: root)
        addTryBase(on: root)
        addTryShadow(on: root)
        polishSoftTrunkMossCrestMaterials(on: root)
    }

    private static func addTryBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTryBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrunkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTryStems(on root: SCNNode) {
        if root.childNode(withName: "htTryStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrunkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTryLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTryLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrunkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTryBees(on root: SCNNode) {
        if root.childNode(withName: "htTryBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrunkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTryDew(on root: SCNNode) {
        if root.childNode(withName: "htTryDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrunkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTryGrass(on root: SCNNode) {
        if root.childNode(withName: "htTryGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrunkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTryButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTryButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrunkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTryStone(on root: SCNNode) {
        if root.childNode(withName: "htTryStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrunkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrySoil(on root: SCNNode) {
        if root.childNode(withName: "htTrySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrunkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTryCloth(on root: SCNNode) {
        if root.childNode(withName: "htTryCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrunkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTryBase(on root: SCNNode) {
        if root.childNode(withName: "htTryBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrunkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTryShadow(on root: SCNNode) {
        if root.childNode(withName: "htTryShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTryShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrunkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrunkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
