import SceneKit
import UIKit

/// Soft HT SoftWelcomeStoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWelcomeStoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPagBlooms(on: root)
        addPagStems(on: root)
        addPagLeaves(on: root)
        addPagBees(on: root)
        addPagDew(on: root)
        addPagGrass(on: root)
        addPagButterfly(on: root)
        addPagStone(on: root)
        addPagSoil(on: root)
        addPagCloth(on: root)
        addPagBase(on: root)
        addPagShadow(on: root)
        polishSoftWelcomeStoneMossCrestMaterials(on: root)
    }

    private static func addPagBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPagBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWelcomeStoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPagStems(on root: SCNNode) {
        if root.childNode(withName: "htPagStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWelcomeStoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPagLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPagLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWelcomeStoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPagBees(on root: SCNNode) {
        if root.childNode(withName: "htPagBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWelcomeStoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPagDew(on root: SCNNode) {
        if root.childNode(withName: "htPagDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWelcomeStoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPagGrass(on root: SCNNode) {
        if root.childNode(withName: "htPagGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWelcomeStoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPagButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPagButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWelcomeStoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPagStone(on root: SCNNode) {
        if root.childNode(withName: "htPagStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWelcomeStoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPagSoil(on root: SCNNode) {
        if root.childNode(withName: "htPagSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWelcomeStoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPagCloth(on root: SCNNode) {
        if root.childNode(withName: "htPagCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWelcomeStoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPagBase(on root: SCNNode) {
        if root.childNode(withName: "htPagBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWelcomeStoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPagShadow(on root: SCNNode) {
        if root.childNode(withName: "htPagShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPagShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWelcomeStoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWelcomeStoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
