import SceneKit
import UIKit

/// Soft HT SoftKopertoxForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKopertoxForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAWBlooms(on: root)
        addFAWStems(on: root)
        addFAWLeaves(on: root)
        addFAWBees(on: root)
        addFAWDew(on: root)
        addFAWGrass(on: root)
        addFAWButterfly(on: root)
        addFAWStone(on: root)
        addFAWSoil(on: root)
        addFAWCloth(on: root)
        addFAWBase(on: root)
        addFAWShadow(on: root)
        polishSoftKopertoxForgeMossCrestMaterials(on: root)
    }

    private static func addFAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKopertoxForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAWStems(on root: SCNNode) {
        if root.childNode(withName: "htFAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKopertoxForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKopertoxForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAWBees(on root: SCNNode) {
        if root.childNode(withName: "htFAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKopertoxForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAWDew(on root: SCNNode) {
        if root.childNode(withName: "htFAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKopertoxForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKopertoxForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKopertoxForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAWStone(on root: SCNNode) {
        if root.childNode(withName: "htFAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKopertoxForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKopertoxForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKopertoxForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAWBase(on root: SCNNode) {
        if root.childNode(withName: "htFAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKopertoxForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKopertoxForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKopertoxForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
