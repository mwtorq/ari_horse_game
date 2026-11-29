import SceneKit
import UIKit

/// Soft HT SoftWashLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTwlBlooms(on: root)
        addTwlStems(on: root)
        addTwlLeaves(on: root)
        addTwlBees(on: root)
        addTwlDew(on: root)
        addTwlGrass(on: root)
        addTwlButterfly(on: root)
        addTwlStone(on: root)
        addTwlSoil(on: root)
        addTwlCloth(on: root)
        addTwlBase(on: root)
        addTwlShadow(on: root)
        polishSoftWashLineMossCrestMaterials(on: root)
    }

    private static func addTwlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTwlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwlStems(on root: SCNNode) {
        if root.childNode(withName: "htTwlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTwlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTwlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTwlBees(on root: SCNNode) {
        if root.childNode(withName: "htTwlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwlDew(on root: SCNNode) {
        if root.childNode(withName: "htTwlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTwlGrass(on root: SCNNode) {
        if root.childNode(withName: "htTwlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTwlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTwlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwlStone(on root: SCNNode) {
        if root.childNode(withName: "htTwlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTwlSoil(on root: SCNNode) {
        if root.childNode(withName: "htTwlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwlCloth(on root: SCNNode) {
        if root.childNode(withName: "htTwlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwlBase(on root: SCNNode) {
        if root.childNode(withName: "htTwlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwlShadow(on root: SCNNode) {
        if root.childNode(withName: "htTwlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwlShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
