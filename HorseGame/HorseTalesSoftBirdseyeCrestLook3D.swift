import SceneKit
import UIKit

/// Soft HT SoftBirdseyeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirdseyeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBrfBlooms(on: root)
        addBrfStems(on: root)
        addBrfLeaves(on: root)
        addBrfBees(on: root)
        addBrfDew(on: root)
        addBrfGrass(on: root)
        addBrfButterfly(on: root)
        addBrfStone(on: root)
        addBrfSoil(on: root)
        addBrfCloth(on: root)
        addBrfBase(on: root)
        addBrfShadow(on: root)
        polishSoftBirdseyeCrestMaterials(on: root)
    }

    private static func addBrfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBrfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirdseyeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrfStems(on root: SCNNode) {
        if root.childNode(withName: "htBrfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirdseyeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBrfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirdseyeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBrfBees(on root: SCNNode) {
        if root.childNode(withName: "htBrfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirdseyeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrfDew(on root: SCNNode) {
        if root.childNode(withName: "htBrfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirdseyeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBrfGrass(on root: SCNNode) {
        if root.childNode(withName: "htBrfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirdseyeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBrfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBrfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirdseyeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrfStone(on root: SCNNode) {
        if root.childNode(withName: "htBrfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirdseyeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrfSoil(on root: SCNNode) {
        if root.childNode(withName: "htBrfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdseyeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrfCloth(on root: SCNNode) {
        if root.childNode(withName: "htBrfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdseyeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrfBase(on root: SCNNode) {
        if root.childNode(withName: "htBrfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdseyeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrfShadow(on root: SCNNode) {
        if root.childNode(withName: "htBrfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdseyeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirdseyeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
