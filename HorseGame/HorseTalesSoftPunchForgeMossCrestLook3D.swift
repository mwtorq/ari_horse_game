import SceneKit
import UIKit

/// Soft HT SoftPunchForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPunchForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYQBlooms(on: root)
        addEYQStems(on: root)
        addEYQLeaves(on: root)
        addEYQBees(on: root)
        addEYQDew(on: root)
        addEYQGrass(on: root)
        addEYQButterfly(on: root)
        addEYQStone(on: root)
        addEYQSoil(on: root)
        addEYQCloth(on: root)
        addEYQBase(on: root)
        addEYQShadow(on: root)
        polishSoftPunchForgeMossCrestMaterials(on: root)
    }

    private static func addEYQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPunchForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYQStems(on root: SCNNode) {
        if root.childNode(withName: "htEYQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPunchForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPunchForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYQBees(on root: SCNNode) {
        if root.childNode(withName: "htEYQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPunchForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYQDew(on root: SCNNode) {
        if root.childNode(withName: "htEYQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPunchForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPunchForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPunchForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYQStone(on root: SCNNode) {
        if root.childNode(withName: "htEYQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPunchForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPunchForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPunchForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYQBase(on root: SCNNode) {
        if root.childNode(withName: "htEYQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPunchForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPunchForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPunchForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
