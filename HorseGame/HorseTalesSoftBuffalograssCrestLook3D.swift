import SceneKit
import UIKit

/// Soft HT SoftBuffalograssCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuffalograssCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBfgBlooms(on: root)
        addBfgStems(on: root)
        addBfgLeaves(on: root)
        addBfgBees(on: root)
        addBfgDew(on: root)
        addBfgGrass(on: root)
        addBfgButterfly(on: root)
        addBfgStone(on: root)
        addBfgSoil(on: root)
        addBfgCloth(on: root)
        addBfgBase(on: root)
        addBfgShadow(on: root)
        polishSoftBuffalograssCrestMaterials(on: root)
    }

    private static func addBfgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBfgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuffalograssCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBfgStems(on root: SCNNode) {
        if root.childNode(withName: "htBfgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuffalograssCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBfgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBfgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuffalograssCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBfgBees(on root: SCNNode) {
        if root.childNode(withName: "htBfgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuffalograssCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBfgDew(on root: SCNNode) {
        if root.childNode(withName: "htBfgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuffalograssCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBfgGrass(on root: SCNNode) {
        if root.childNode(withName: "htBfgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuffalograssCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBfgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBfgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuffalograssCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBfgStone(on root: SCNNode) {
        if root.childNode(withName: "htBfgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuffalograssCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBfgSoil(on root: SCNNode) {
        if root.childNode(withName: "htBfgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuffalograssCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBfgCloth(on root: SCNNode) {
        if root.childNode(withName: "htBfgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuffalograssCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBfgBase(on root: SCNNode) {
        if root.childNode(withName: "htBfgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuffalograssCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBfgShadow(on root: SCNNode) {
        if root.childNode(withName: "htBfgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfgShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuffalograssCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuffalograssCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
