import SceneKit
import UIKit

/// Soft HT SoftPollardWillowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPollardWillowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPBBlooms(on: root)
        addAPBStems(on: root)
        addAPBLeaves(on: root)
        addAPBBees(on: root)
        addAPBDew(on: root)
        addAPBGrass(on: root)
        addAPBButterfly(on: root)
        addAPBStone(on: root)
        addAPBSoil(on: root)
        addAPBCloth(on: root)
        addAPBBase(on: root)
        addAPBShadow(on: root)
        polishSoftPollardWillowMossCrestMaterials(on: root)
    }

    private static func addAPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPollardWillowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPBStems(on root: SCNNode) {
        if root.childNode(withName: "htAPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPollardWillowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPollardWillowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPBBees(on root: SCNNode) {
        if root.childNode(withName: "htAPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPollardWillowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPBDew(on root: SCNNode) {
        if root.childNode(withName: "htAPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPollardWillowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPollardWillowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPollardWillowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPBStone(on root: SCNNode) {
        if root.childNode(withName: "htAPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPollardWillowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPollardWillowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPollardWillowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPBBase(on root: SCNNode) {
        if root.childNode(withName: "htAPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPollardWillowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPollardWillowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPollardWillowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
