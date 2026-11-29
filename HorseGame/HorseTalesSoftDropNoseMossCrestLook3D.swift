import SceneKit
import UIKit

/// Soft HT SoftDropNoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDropNoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWKBlooms(on: root)
        addAWKStems(on: root)
        addAWKLeaves(on: root)
        addAWKBees(on: root)
        addAWKDew(on: root)
        addAWKGrass(on: root)
        addAWKButterfly(on: root)
        addAWKStone(on: root)
        addAWKSoil(on: root)
        addAWKCloth(on: root)
        addAWKBase(on: root)
        addAWKShadow(on: root)
        polishSoftDropNoseMossCrestMaterials(on: root)
    }

    private static func addAWKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDropNoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWKStems(on root: SCNNode) {
        if root.childNode(withName: "htAWKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDropNoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDropNoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWKBees(on root: SCNNode) {
        if root.childNode(withName: "htAWKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDropNoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWKDew(on root: SCNNode) {
        if root.childNode(withName: "htAWKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDropNoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDropNoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDropNoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWKStone(on root: SCNNode) {
        if root.childNode(withName: "htAWKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDropNoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDropNoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDropNoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWKBase(on root: SCNNode) {
        if root.childNode(withName: "htAWKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDropNoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDropNoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDropNoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
