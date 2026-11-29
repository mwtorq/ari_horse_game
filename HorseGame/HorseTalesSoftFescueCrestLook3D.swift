import SceneKit
import UIKit

/// Soft HT SoftFescueCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFescueCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFscBlooms(on: root)
        addFscStems(on: root)
        addFscLeaves(on: root)
        addFscBees(on: root)
        addFscDew(on: root)
        addFscGrass(on: root)
        addFscButterfly(on: root)
        addFscStone(on: root)
        addFscSoil(on: root)
        addFscCloth(on: root)
        addFscBase(on: root)
        addFscShadow(on: root)
        polishSoftFescueCrestMaterials(on: root)
    }

    private static func addFscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFescueCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFscStems(on root: SCNNode) {
        if root.childNode(withName: "htFscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFescueCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFescueCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFscBees(on root: SCNNode) {
        if root.childNode(withName: "htFscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFescueCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFscDew(on root: SCNNode) {
        if root.childNode(withName: "htFscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFescueCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFscGrass(on root: SCNNode) {
        if root.childNode(withName: "htFscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFescueCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFescueCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFscStone(on root: SCNNode) {
        if root.childNode(withName: "htFscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFescueCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFscSoil(on root: SCNNode) {
        if root.childNode(withName: "htFscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFescueCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFscCloth(on root: SCNNode) {
        if root.childNode(withName: "htFscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFescueCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFscBase(on root: SCNNode) {
        if root.childNode(withName: "htFscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFescueCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFscShadow(on root: SCNNode) {
        if root.childNode(withName: "htFscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFscShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFescueCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFescueCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
