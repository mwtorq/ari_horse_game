import SceneKit
import UIKit

/// Soft HT SoftScorpionBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScorpionBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNyyBlooms(on: root)
        addNyyStems(on: root)
        addNyyLeaves(on: root)
        addNyyBees(on: root)
        addNyyDew(on: root)
        addNyyGrass(on: root)
        addNyyButterfly(on: root)
        addNyyStone(on: root)
        addNyySoil(on: root)
        addNyyCloth(on: root)
        addNyyBase(on: root)
        addNyyShadow(on: root)
        polishSoftScorpionBloomCrestMaterials(on: root)
    }

    private static func addNyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softScorpionBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNyyStems(on root: SCNNode) {
        if root.childNode(withName: "htNyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softScorpionBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softScorpionBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNyyBees(on root: SCNNode) {
        if root.childNode(withName: "htNyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softScorpionBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNyyDew(on root: SCNNode) {
        if root.childNode(withName: "htNyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softScorpionBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htNyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softScorpionBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softScorpionBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNyyStone(on root: SCNNode) {
        if root.childNode(withName: "htNyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softScorpionBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNyySoil(on root: SCNNode) {
        if root.childNode(withName: "htNyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyySoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScorpionBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htNyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScorpionBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNyyBase(on root: SCNNode) {
        if root.childNode(withName: "htNyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScorpionBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htNyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNyyShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScorpionBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScorpionBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
