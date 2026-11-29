import SceneKit
import UIKit

/// Soft HT SoftHoneybeeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoneybeeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZhwBlooms(on: root)
        addZhwStems(on: root)
        addZhwLeaves(on: root)
        addZhwBees(on: root)
        addZhwDew(on: root)
        addZhwGrass(on: root)
        addZhwButterfly(on: root)
        addZhwStone(on: root)
        addZhwSoil(on: root)
        addZhwCloth(on: root)
        addZhwBase(on: root)
        addZhwShadow(on: root)
        polishSoftHoneybeeMossCrestMaterials(on: root)
    }

    private static func addZhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoneybeeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZhwStems(on root: SCNNode) {
        if root.childNode(withName: "htZhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoneybeeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoneybeeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZhwBees(on root: SCNNode) {
        if root.childNode(withName: "htZhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoneybeeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZhwDew(on root: SCNNode) {
        if root.childNode(withName: "htZhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoneybeeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htZhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoneybeeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoneybeeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZhwStone(on root: SCNNode) {
        if root.childNode(withName: "htZhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoneybeeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htZhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneybeeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htZhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneybeeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZhwBase(on root: SCNNode) {
        if root.childNode(withName: "htZhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneybeeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htZhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneybeeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoneybeeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
