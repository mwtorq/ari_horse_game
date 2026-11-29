import SceneKit
import UIKit

/// Soft HT SoftSandPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSpcBlooms(on: root)
        addSpcStems(on: root)
        addSpcLeaves(on: root)
        addSpcBees(on: root)
        addSpcDew(on: root)
        addSpcGrass(on: root)
        addSpcButterfly(on: root)
        addSpcStone(on: root)
        addSpcSoil(on: root)
        addSpcCloth(on: root)
        addSpcBase(on: root)
        addSpcShadow(on: root)
        polishSoftSandPrairieCrestMaterials(on: root)
    }

    private static func addSpcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpcStems(on root: SCNNode) {
        if root.childNode(withName: "htSpcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpcBees(on root: SCNNode) {
        if root.childNode(withName: "htSpcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpcDew(on root: SCNNode) {
        if root.childNode(withName: "htSpcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpcGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpcStone(on root: SCNNode) {
        if root.childNode(withName: "htSpcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpcSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpcCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpcBase(on root: SCNNode) {
        if root.childNode(withName: "htSpcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpcShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpcShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
