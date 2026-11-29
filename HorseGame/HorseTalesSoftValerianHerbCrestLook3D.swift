import SceneKit
import UIKit

/// Soft HT SoftValerianHerbCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValerianHerbCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVlhBlooms(on: root)
        addVlhStems(on: root)
        addVlhLeaves(on: root)
        addVlhBees(on: root)
        addVlhDew(on: root)
        addVlhGrass(on: root)
        addVlhButterfly(on: root)
        addVlhStone(on: root)
        addVlhSoil(on: root)
        addVlhCloth(on: root)
        addVlhBase(on: root)
        addVlhShadow(on: root)
        polishSoftValerianHerbCrestMaterials(on: root)
    }

    private static func addVlhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVlhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softValerianHerbCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlhStems(on root: SCNNode) {
        if root.childNode(withName: "htVlhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softValerianHerbCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVlhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVlhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softValerianHerbCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVlhBees(on root: SCNNode) {
        if root.childNode(withName: "htVlhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softValerianHerbCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlhDew(on root: SCNNode) {
        if root.childNode(withName: "htVlhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softValerianHerbCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVlhGrass(on root: SCNNode) {
        if root.childNode(withName: "htVlhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softValerianHerbCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVlhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVlhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softValerianHerbCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlhStone(on root: SCNNode) {
        if root.childNode(withName: "htVlhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softValerianHerbCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVlhSoil(on root: SCNNode) {
        if root.childNode(withName: "htVlhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softValerianHerbCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlhCloth(on root: SCNNode) {
        if root.childNode(withName: "htVlhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softValerianHerbCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlhBase(on root: SCNNode) {
        if root.childNode(withName: "htVlhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softValerianHerbCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlhShadow(on root: SCNNode) {
        if root.childNode(withName: "htVlhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlhShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softValerianHerbCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValerianHerbCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
