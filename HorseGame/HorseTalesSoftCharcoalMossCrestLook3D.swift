import SceneKit
import UIKit

/// Soft HT SoftCharcoalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCharcoalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBkiBlooms(on: root)
        addBkiStems(on: root)
        addBkiLeaves(on: root)
        addBkiBees(on: root)
        addBkiDew(on: root)
        addBkiGrass(on: root)
        addBkiButterfly(on: root)
        addBkiStone(on: root)
        addBkiSoil(on: root)
        addBkiCloth(on: root)
        addBkiBase(on: root)
        addBkiShadow(on: root)
        polishSoftCharcoalMossCrestMaterials(on: root)
    }

    private static func addBkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCharcoalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkiStems(on root: SCNNode) {
        if root.childNode(withName: "htBkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCharcoalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCharcoalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBkiBees(on root: SCNNode) {
        if root.childNode(withName: "htBkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCharcoalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkiDew(on root: SCNNode) {
        if root.childNode(withName: "htBkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCharcoalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htBkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCharcoalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCharcoalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkiStone(on root: SCNNode) {
        if root.childNode(withName: "htBkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCharcoalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htBkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCharcoalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htBkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCharcoalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkiBase(on root: SCNNode) {
        if root.childNode(withName: "htBkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCharcoalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htBkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCharcoalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCharcoalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
