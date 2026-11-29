import SceneKit
import UIKit

/// Soft HT SoftClotheslineExpandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClotheslineExpandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZeiBlooms(on: root)
        addZeiStems(on: root)
        addZeiLeaves(on: root)
        addZeiBees(on: root)
        addZeiDew(on: root)
        addZeiGrass(on: root)
        addZeiButterfly(on: root)
        addZeiStone(on: root)
        addZeiSoil(on: root)
        addZeiCloth(on: root)
        addZeiBase(on: root)
        addZeiShadow(on: root)
        polishSoftClotheslineExpandMossCrestMaterials(on: root)
    }

    private static func addZeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softClotheslineExpandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZeiStems(on root: SCNNode) {
        if root.childNode(withName: "htZeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softClotheslineExpandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softClotheslineExpandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZeiBees(on root: SCNNode) {
        if root.childNode(withName: "htZeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softClotheslineExpandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZeiDew(on root: SCNNode) {
        if root.childNode(withName: "htZeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softClotheslineExpandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softClotheslineExpandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softClotheslineExpandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZeiStone(on root: SCNNode) {
        if root.childNode(withName: "htZeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softClotheslineExpandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClotheslineExpandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClotheslineExpandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZeiBase(on root: SCNNode) {
        if root.childNode(withName: "htZeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClotheslineExpandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClotheslineExpandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClotheslineExpandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
