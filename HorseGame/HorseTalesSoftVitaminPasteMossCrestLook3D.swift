import SceneKit
import UIKit

/// Soft HT SoftVitaminPasteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVitaminPasteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSWBlooms(on: root)
        addBSWStems(on: root)
        addBSWLeaves(on: root)
        addBSWBees(on: root)
        addBSWDew(on: root)
        addBSWGrass(on: root)
        addBSWButterfly(on: root)
        addBSWStone(on: root)
        addBSWSoil(on: root)
        addBSWCloth(on: root)
        addBSWBase(on: root)
        addBSWShadow(on: root)
        polishSoftVitaminPasteMossCrestMaterials(on: root)
    }

    private static func addBSWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVitaminPasteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSWStems(on root: SCNNode) {
        if root.childNode(withName: "htBSWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVitaminPasteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVitaminPasteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSWBees(on root: SCNNode) {
        if root.childNode(withName: "htBSWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVitaminPasteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSWDew(on root: SCNNode) {
        if root.childNode(withName: "htBSWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVitaminPasteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVitaminPasteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVitaminPasteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSWStone(on root: SCNNode) {
        if root.childNode(withName: "htBSWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVitaminPasteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVitaminPasteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVitaminPasteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSWBase(on root: SCNNode) {
        if root.childNode(withName: "htBSWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVitaminPasteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVitaminPasteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVitaminPasteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
