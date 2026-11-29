import SceneKit
import UIKit

/// Soft HT SoftBlackberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEowBlooms(on: root)
        addEowStems(on: root)
        addEowLeaves(on: root)
        addEowBees(on: root)
        addEowDew(on: root)
        addEowGrass(on: root)
        addEowButterfly(on: root)
        addEowStone(on: root)
        addEowSoil(on: root)
        addEowCloth(on: root)
        addEowBase(on: root)
        addEowShadow(on: root)
        polishSoftBlackberryMossCrestMaterials(on: root)
    }

    private static func addEowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEowStems(on root: SCNNode) {
        if root.childNode(withName: "htEowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEowBees(on root: SCNNode) {
        if root.childNode(withName: "htEowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEowDew(on root: SCNNode) {
        if root.childNode(withName: "htEowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEowGrass(on root: SCNNode) {
        if root.childNode(withName: "htEowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEowStone(on root: SCNNode) {
        if root.childNode(withName: "htEowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEowSoil(on root: SCNNode) {
        if root.childNode(withName: "htEowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEowCloth(on root: SCNNode) {
        if root.childNode(withName: "htEowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEowBase(on root: SCNNode) {
        if root.childNode(withName: "htEowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEowShadow(on root: SCNNode) {
        if root.childNode(withName: "htEowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEowShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
