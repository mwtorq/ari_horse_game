import SceneKit
import UIKit

/// Soft HT SoftFlyWipeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlyWipeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBQBlooms(on: root)
        addBBQStems(on: root)
        addBBQLeaves(on: root)
        addBBQBees(on: root)
        addBBQDew(on: root)
        addBBQGrass(on: root)
        addBBQButterfly(on: root)
        addBBQStone(on: root)
        addBBQSoil(on: root)
        addBBQCloth(on: root)
        addBBQBase(on: root)
        addBBQShadow(on: root)
        polishSoftFlyWipeMossCrestMaterials(on: root)
    }

    private static func addBBQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlyWipeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBQStems(on root: SCNNode) {
        if root.childNode(withName: "htBBQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlyWipeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlyWipeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBQBees(on root: SCNNode) {
        if root.childNode(withName: "htBBQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlyWipeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBQDew(on root: SCNNode) {
        if root.childNode(withName: "htBBQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlyWipeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlyWipeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlyWipeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBQStone(on root: SCNNode) {
        if root.childNode(withName: "htBBQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlyWipeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyWipeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyWipeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBQBase(on root: SCNNode) {
        if root.childNode(withName: "htBBQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyWipeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyWipeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlyWipeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
