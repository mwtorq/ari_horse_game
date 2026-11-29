import SceneKit
import UIKit

/// Soft HT SoftZerkFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftZerkFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECQBlooms(on: root)
        addECQStems(on: root)
        addECQLeaves(on: root)
        addECQBees(on: root)
        addECQDew(on: root)
        addECQGrass(on: root)
        addECQButterfly(on: root)
        addECQStone(on: root)
        addECQSoil(on: root)
        addECQCloth(on: root)
        addECQBase(on: root)
        addECQShadow(on: root)
        polishSoftZerkFittingMossCrestMaterials(on: root)
    }

    private static func addECQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softZerkFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECQStems(on root: SCNNode) {
        if root.childNode(withName: "htECQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softZerkFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softZerkFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECQBees(on root: SCNNode) {
        if root.childNode(withName: "htECQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softZerkFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECQDew(on root: SCNNode) {
        if root.childNode(withName: "htECQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softZerkFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECQGrass(on root: SCNNode) {
        if root.childNode(withName: "htECQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softZerkFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softZerkFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECQStone(on root: SCNNode) {
        if root.childNode(withName: "htECQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softZerkFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECQSoil(on root: SCNNode) {
        if root.childNode(withName: "htECQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZerkFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECQCloth(on root: SCNNode) {
        if root.childNode(withName: "htECQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZerkFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECQBase(on root: SCNNode) {
        if root.childNode(withName: "htECQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZerkFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECQShadow(on root: SCNNode) {
        if root.childNode(withName: "htECQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZerkFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftZerkFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
