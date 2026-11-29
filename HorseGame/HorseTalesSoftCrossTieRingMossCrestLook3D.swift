import SceneKit
import UIKit

/// Soft HT SoftCrossTieRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCQBlooms(on: root)
        addHCQStems(on: root)
        addHCQLeaves(on: root)
        addHCQBees(on: root)
        addHCQDew(on: root)
        addHCQGrass(on: root)
        addHCQButterfly(on: root)
        addHCQStone(on: root)
        addHCQSoil(on: root)
        addHCQCloth(on: root)
        addHCQBase(on: root)
        addHCQShadow(on: root)
        polishSoftCrossTieRingMossCrestMaterials(on: root)
    }

    private static func addHCQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCQStems(on root: SCNNode) {
        if root.childNode(withName: "htHCQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCQBees(on root: SCNNode) {
        if root.childNode(withName: "htHCQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCQDew(on root: SCNNode) {
        if root.childNode(withName: "htHCQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCQStone(on root: SCNNode) {
        if root.childNode(withName: "htHCQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCQBase(on root: SCNNode) {
        if root.childNode(withName: "htHCQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
