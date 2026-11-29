import SceneKit
import UIKit

/// Soft HT SoftPrincessPineCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrincessPineCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCbnBlooms(on: root)
        addCbnStems(on: root)
        addCbnLeaves(on: root)
        addCbnBees(on: root)
        addCbnDew(on: root)
        addCbnGrass(on: root)
        addCbnButterfly(on: root)
        addCbnStone(on: root)
        addCbnSoil(on: root)
        addCbnCloth(on: root)
        addCbnBase(on: root)
        addCbnShadow(on: root)
        polishSoftPrincessPineCrestMaterials(on: root)
    }

    private static func addCbnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrincessPineCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbnStems(on root: SCNNode) {
        if root.childNode(withName: "htCbnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrincessPineCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrincessPineCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbnBees(on root: SCNNode) {
        if root.childNode(withName: "htCbnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrincessPineCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbnDew(on root: SCNNode) {
        if root.childNode(withName: "htCbnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrincessPineCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbnGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrincessPineCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrincessPineCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbnStone(on root: SCNNode) {
        if root.childNode(withName: "htCbnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrincessPineCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbnSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPrincessPineCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbnCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPrincessPineCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbnBase(on root: SCNNode) {
        if root.childNode(withName: "htCbnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPrincessPineCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbnShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbnShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPrincessPineCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrincessPineCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
