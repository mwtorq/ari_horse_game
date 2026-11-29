import SceneKit
import UIKit

/// Soft HT SoftYellowSlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYellowSlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXpwBlooms(on: root)
        addXpwStems(on: root)
        addXpwLeaves(on: root)
        addXpwBees(on: root)
        addXpwDew(on: root)
        addXpwGrass(on: root)
        addXpwButterfly(on: root)
        addXpwStone(on: root)
        addXpwSoil(on: root)
        addXpwCloth(on: root)
        addXpwBase(on: root)
        addXpwShadow(on: root)
        polishSoftYellowSlimeCrestMaterials(on: root)
    }

    private static func addXpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softYellowSlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXpwStems(on root: SCNNode) {
        if root.childNode(withName: "htXpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softYellowSlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softYellowSlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXpwBees(on root: SCNNode) {
        if root.childNode(withName: "htXpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softYellowSlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXpwDew(on root: SCNNode) {
        if root.childNode(withName: "htXpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softYellowSlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htXpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softYellowSlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softYellowSlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXpwStone(on root: SCNNode) {
        if root.childNode(withName: "htXpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softYellowSlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htXpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowSlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htXpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowSlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXpwBase(on root: SCNNode) {
        if root.childNode(withName: "htXpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowSlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htXpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowSlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYellowSlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
