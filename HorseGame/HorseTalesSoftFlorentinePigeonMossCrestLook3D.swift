import SceneKit
import UIKit

/// Soft HT SoftFlorentinePigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlorentinePigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPWBlooms(on: root)
        addBPWStems(on: root)
        addBPWLeaves(on: root)
        addBPWBees(on: root)
        addBPWDew(on: root)
        addBPWGrass(on: root)
        addBPWButterfly(on: root)
        addBPWStone(on: root)
        addBPWSoil(on: root)
        addBPWCloth(on: root)
        addBPWBase(on: root)
        addBPWShadow(on: root)
        polishSoftFlorentinePigeonMossCrestMaterials(on: root)
    }

    private static func addBPWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlorentinePigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPWStems(on root: SCNNode) {
        if root.childNode(withName: "htBPWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlorentinePigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlorentinePigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPWBees(on root: SCNNode) {
        if root.childNode(withName: "htBPWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlorentinePigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPWDew(on root: SCNNode) {
        if root.childNode(withName: "htBPWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlorentinePigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlorentinePigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlorentinePigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPWStone(on root: SCNNode) {
        if root.childNode(withName: "htBPWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlorentinePigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlorentinePigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlorentinePigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPWBase(on root: SCNNode) {
        if root.childNode(withName: "htBPWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlorentinePigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPWShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlorentinePigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlorentinePigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
