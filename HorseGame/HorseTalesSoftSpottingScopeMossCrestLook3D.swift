import SceneKit
import UIKit

/// Soft HT SoftSpottingScopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpottingScopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSZBlooms(on: root)
        addDSZStems(on: root)
        addDSZLeaves(on: root)
        addDSZBees(on: root)
        addDSZDew(on: root)
        addDSZGrass(on: root)
        addDSZButterfly(on: root)
        addDSZStone(on: root)
        addDSZSoil(on: root)
        addDSZCloth(on: root)
        addDSZBase(on: root)
        addDSZShadow(on: root)
        polishSoftSpottingScopeMossCrestMaterials(on: root)
    }

    private static func addDSZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpottingScopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSZStems(on root: SCNNode) {
        if root.childNode(withName: "htDSZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpottingScopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpottingScopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSZBees(on root: SCNNode) {
        if root.childNode(withName: "htDSZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpottingScopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSZDew(on root: SCNNode) {
        if root.childNode(withName: "htDSZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpottingScopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpottingScopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpottingScopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSZStone(on root: SCNNode) {
        if root.childNode(withName: "htDSZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpottingScopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpottingScopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpottingScopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSZBase(on root: SCNNode) {
        if root.childNode(withName: "htDSZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpottingScopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpottingScopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpottingScopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
