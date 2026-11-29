import SceneKit
import UIKit

/// Soft HT SoftTulsiCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTulsiCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTumBlooms(on: root)
        addTumStems(on: root)
        addTumLeaves(on: root)
        addTumBees(on: root)
        addTumDew(on: root)
        addTumGrass(on: root)
        addTumButterfly(on: root)
        addTumStone(on: root)
        addTumSoil(on: root)
        addTumCloth(on: root)
        addTumBase(on: root)
        addTumShadow(on: root)
        polishSoftTulsiCrestMaterials(on: root)
    }

    private static func addTumBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTumBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTulsiCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTumStems(on root: SCNNode) {
        if root.childNode(withName: "htTumStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTulsiCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTumLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTumLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTulsiCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTumBees(on root: SCNNode) {
        if root.childNode(withName: "htTumBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTulsiCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTumDew(on root: SCNNode) {
        if root.childNode(withName: "htTumDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTulsiCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTumGrass(on root: SCNNode) {
        if root.childNode(withName: "htTumGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTulsiCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTumButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTumButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTulsiCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTumStone(on root: SCNNode) {
        if root.childNode(withName: "htTumStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTulsiCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTumSoil(on root: SCNNode) {
        if root.childNode(withName: "htTumSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTulsiCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTumCloth(on root: SCNNode) {
        if root.childNode(withName: "htTumCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTulsiCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTumBase(on root: SCNNode) {
        if root.childNode(withName: "htTumBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTulsiCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTumShadow(on root: SCNNode) {
        if root.childNode(withName: "htTumShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTumShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTulsiCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTulsiCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
