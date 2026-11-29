import SceneKit
import UIKit

/// Soft HT SoftPoulticeBootForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoulticeBootForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZVBlooms(on: root)
        addEZVStems(on: root)
        addEZVLeaves(on: root)
        addEZVBees(on: root)
        addEZVDew(on: root)
        addEZVGrass(on: root)
        addEZVButterfly(on: root)
        addEZVStone(on: root)
        addEZVSoil(on: root)
        addEZVCloth(on: root)
        addEZVBase(on: root)
        addEZVShadow(on: root)
        polishSoftPoulticeBootForgeMossCrestMaterials(on: root)
    }

    private static func addEZVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoulticeBootForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZVStems(on root: SCNNode) {
        if root.childNode(withName: "htEZVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoulticeBootForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoulticeBootForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZVBees(on root: SCNNode) {
        if root.childNode(withName: "htEZVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoulticeBootForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZVDew(on root: SCNNode) {
        if root.childNode(withName: "htEZVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoulticeBootForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoulticeBootForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoulticeBootForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZVStone(on root: SCNNode) {
        if root.childNode(withName: "htEZVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoulticeBootForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPoulticeBootForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPoulticeBootForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZVBase(on root: SCNNode) {
        if root.childNode(withName: "htEZVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPoulticeBootForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPoulticeBootForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoulticeBootForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
