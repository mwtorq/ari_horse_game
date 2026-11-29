import SceneKit
import UIKit

/// Soft HT SoftMatsutakeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMatsutakeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMawBlooms(on: root)
        addMawStems(on: root)
        addMawLeaves(on: root)
        addMawBees(on: root)
        addMawDew(on: root)
        addMawGrass(on: root)
        addMawButterfly(on: root)
        addMawStone(on: root)
        addMawSoil(on: root)
        addMawCloth(on: root)
        addMawBase(on: root)
        addMawShadow(on: root)
        polishSoftMatsutakeCrestMaterials(on: root)
    }

    private static func addMawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMatsutakeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMawStems(on root: SCNNode) {
        if root.childNode(withName: "htMawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMatsutakeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMatsutakeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMawBees(on root: SCNNode) {
        if root.childNode(withName: "htMawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMatsutakeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMawDew(on root: SCNNode) {
        if root.childNode(withName: "htMawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMatsutakeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMawGrass(on root: SCNNode) {
        if root.childNode(withName: "htMawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMatsutakeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMatsutakeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMawStone(on root: SCNNode) {
        if root.childNode(withName: "htMawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMatsutakeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMawSoil(on root: SCNNode) {
        if root.childNode(withName: "htMawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMatsutakeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMawCloth(on root: SCNNode) {
        if root.childNode(withName: "htMawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMatsutakeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMawBase(on root: SCNNode) {
        if root.childNode(withName: "htMawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMatsutakeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMawShadow(on root: SCNNode) {
        if root.childNode(withName: "htMawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMawShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMatsutakeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMatsutakeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
