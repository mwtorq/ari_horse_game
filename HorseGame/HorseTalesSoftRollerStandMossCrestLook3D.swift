import SceneKit
import UIKit

/// Soft HT SoftRollerStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollerStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJQBlooms(on: root)
        addEJQStems(on: root)
        addEJQLeaves(on: root)
        addEJQBees(on: root)
        addEJQDew(on: root)
        addEJQGrass(on: root)
        addEJQButterfly(on: root)
        addEJQStone(on: root)
        addEJQSoil(on: root)
        addEJQCloth(on: root)
        addEJQBase(on: root)
        addEJQShadow(on: root)
        polishSoftRollerStandMossCrestMaterials(on: root)
    }

    private static func addEJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollerStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJQStems(on root: SCNNode) {
        if root.childNode(withName: "htEJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollerStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollerStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJQBees(on root: SCNNode) {
        if root.childNode(withName: "htEJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollerStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJQDew(on root: SCNNode) {
        if root.childNode(withName: "htEJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollerStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollerStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollerStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJQStone(on root: SCNNode) {
        if root.childNode(withName: "htEJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollerStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollerStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollerStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJQBase(on root: SCNNode) {
        if root.childNode(withName: "htEJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollerStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollerStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollerStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
