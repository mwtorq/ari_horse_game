import SceneKit
import UIKit

/// Soft HT SoftCloudBootForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCloudBootForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZZBlooms(on: root)
        addEZZStems(on: root)
        addEZZLeaves(on: root)
        addEZZBees(on: root)
        addEZZDew(on: root)
        addEZZGrass(on: root)
        addEZZButterfly(on: root)
        addEZZStone(on: root)
        addEZZSoil(on: root)
        addEZZCloth(on: root)
        addEZZBase(on: root)
        addEZZShadow(on: root)
        polishSoftCloudBootForgeMossCrestMaterials(on: root)
    }

    private static func addEZZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCloudBootForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZZStems(on root: SCNNode) {
        if root.childNode(withName: "htEZZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCloudBootForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCloudBootForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZZBees(on root: SCNNode) {
        if root.childNode(withName: "htEZZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCloudBootForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZZDew(on root: SCNNode) {
        if root.childNode(withName: "htEZZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCloudBootForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCloudBootForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCloudBootForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZZStone(on root: SCNNode) {
        if root.childNode(withName: "htEZZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCloudBootForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCloudBootForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCloudBootForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZZBase(on root: SCNNode) {
        if root.childNode(withName: "htEZZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCloudBootForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCloudBootForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCloudBootForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
