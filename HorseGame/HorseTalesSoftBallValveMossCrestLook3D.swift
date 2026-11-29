import SceneKit
import UIKit

/// Soft HT SoftBallValveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBallValveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVKBlooms(on: root)
        addAVKStems(on: root)
        addAVKLeaves(on: root)
        addAVKBees(on: root)
        addAVKDew(on: root)
        addAVKGrass(on: root)
        addAVKButterfly(on: root)
        addAVKStone(on: root)
        addAVKSoil(on: root)
        addAVKCloth(on: root)
        addAVKBase(on: root)
        addAVKShadow(on: root)
        polishSoftBallValveMossCrestMaterials(on: root)
    }

    private static func addAVKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBallValveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVKStems(on root: SCNNode) {
        if root.childNode(withName: "htAVKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBallValveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBallValveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVKBees(on root: SCNNode) {
        if root.childNode(withName: "htAVKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBallValveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVKDew(on root: SCNNode) {
        if root.childNode(withName: "htAVKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBallValveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBallValveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBallValveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVKStone(on root: SCNNode) {
        if root.childNode(withName: "htAVKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBallValveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBallValveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBallValveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVKBase(on root: SCNNode) {
        if root.childNode(withName: "htAVKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBallValveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBallValveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBallValveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
