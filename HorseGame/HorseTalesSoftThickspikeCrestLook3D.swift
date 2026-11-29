import SceneKit
import UIKit

/// Soft HT SoftThickspikeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThickspikeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTscBlooms(on: root)
        addTscStems(on: root)
        addTscLeaves(on: root)
        addTscBees(on: root)
        addTscDew(on: root)
        addTscGrass(on: root)
        addTscButterfly(on: root)
        addTscStone(on: root)
        addTscSoil(on: root)
        addTscCloth(on: root)
        addTscBase(on: root)
        addTscShadow(on: root)
        polishSoftThickspikeCrestMaterials(on: root)
    }

    private static func addTscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThickspikeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTscStems(on root: SCNNode) {
        if root.childNode(withName: "htTscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThickspikeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThickspikeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTscBees(on root: SCNNode) {
        if root.childNode(withName: "htTscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThickspikeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTscDew(on root: SCNNode) {
        if root.childNode(withName: "htTscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThickspikeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTscGrass(on root: SCNNode) {
        if root.childNode(withName: "htTscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThickspikeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThickspikeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTscStone(on root: SCNNode) {
        if root.childNode(withName: "htTscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThickspikeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTscSoil(on root: SCNNode) {
        if root.childNode(withName: "htTscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThickspikeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTscCloth(on root: SCNNode) {
        if root.childNode(withName: "htTscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThickspikeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTscBase(on root: SCNNode) {
        if root.childNode(withName: "htTscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThickspikeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTscShadow(on root: SCNNode) {
        if root.childNode(withName: "htTscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTscShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThickspikeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThickspikeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
