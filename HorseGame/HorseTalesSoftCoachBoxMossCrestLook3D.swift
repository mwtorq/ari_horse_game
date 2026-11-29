import SceneKit
import UIKit

/// Soft HT SoftCoachBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoachBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXEBlooms(on: root)
        addBXEStems(on: root)
        addBXELeaves(on: root)
        addBXEBees(on: root)
        addBXEDew(on: root)
        addBXEGrass(on: root)
        addBXEButterfly(on: root)
        addBXEStone(on: root)
        addBXESoil(on: root)
        addBXECloth(on: root)
        addBXEBase(on: root)
        addBXEShadow(on: root)
        polishSoftCoachBoxMossCrestMaterials(on: root)
    }

    private static func addBXEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoachBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXEStems(on root: SCNNode) {
        if root.childNode(withName: "htBXEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoachBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoachBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXEBees(on root: SCNNode) {
        if root.childNode(withName: "htBXEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoachBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXEDew(on root: SCNNode) {
        if root.childNode(withName: "htBXEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoachBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoachBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoachBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXEStone(on root: SCNNode) {
        if root.childNode(withName: "htBXEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoachBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXESoil(on root: SCNNode) {
        if root.childNode(withName: "htBXESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoachBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXECloth(on root: SCNNode) {
        if root.childNode(withName: "htBXECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoachBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXEBase(on root: SCNNode) {
        if root.childNode(withName: "htBXEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoachBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoachBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoachBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
