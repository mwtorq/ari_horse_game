import SceneKit
import UIKit

/// Soft HT SoftLungingWhipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungingWhipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZbfBlooms(on: root)
        addZbfStems(on: root)
        addZbfLeaves(on: root)
        addZbfBees(on: root)
        addZbfDew(on: root)
        addZbfGrass(on: root)
        addZbfButterfly(on: root)
        addZbfStone(on: root)
        addZbfSoil(on: root)
        addZbfCloth(on: root)
        addZbfBase(on: root)
        addZbfShadow(on: root)
        polishSoftLungingWhipMossCrestMaterials(on: root)
    }

    private static func addZbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungingWhipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbfStems(on root: SCNNode) {
        if root.childNode(withName: "htZbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungingWhipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungingWhipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZbfBees(on root: SCNNode) {
        if root.childNode(withName: "htZbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungingWhipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbfDew(on root: SCNNode) {
        if root.childNode(withName: "htZbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungingWhipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htZbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungingWhipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungingWhipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbfStone(on root: SCNNode) {
        if root.childNode(withName: "htZbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungingWhipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htZbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLungingWhipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htZbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLungingWhipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbfBase(on root: SCNNode) {
        if root.childNode(withName: "htZbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLungingWhipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htZbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLungingWhipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungingWhipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
