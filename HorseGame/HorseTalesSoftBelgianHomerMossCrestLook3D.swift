import SceneKit
import UIKit

/// Soft HT SoftBelgianHomerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBelgianHomerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPPBlooms(on: root)
        addBPPStems(on: root)
        addBPPLeaves(on: root)
        addBPPBees(on: root)
        addBPPDew(on: root)
        addBPPGrass(on: root)
        addBPPButterfly(on: root)
        addBPPStone(on: root)
        addBPPSoil(on: root)
        addBPPCloth(on: root)
        addBPPBase(on: root)
        addBPPShadow(on: root)
        polishSoftBelgianHomerMossCrestMaterials(on: root)
    }

    private static func addBPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBelgianHomerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPPStems(on root: SCNNode) {
        if root.childNode(withName: "htBPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBelgianHomerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBelgianHomerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPPBees(on root: SCNNode) {
        if root.childNode(withName: "htBPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBelgianHomerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPPDew(on root: SCNNode) {
        if root.childNode(withName: "htBPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBelgianHomerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBelgianHomerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBelgianHomerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPPStone(on root: SCNNode) {
        if root.childNode(withName: "htBPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBelgianHomerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBelgianHomerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBelgianHomerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPPBase(on root: SCNNode) {
        if root.childNode(withName: "htBPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBelgianHomerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBelgianHomerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBelgianHomerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
