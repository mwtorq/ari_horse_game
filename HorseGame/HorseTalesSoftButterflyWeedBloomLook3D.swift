import SceneKit
import UIKit

/// Soft HT SoftButterflyWeedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterflyWeedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBwbBlooms(on: root)
        addBwbStems(on: root)
        addBwbLeaves(on: root)
        addBwbBees(on: root)
        addBwbDew(on: root)
        addBwbGrass(on: root)
        addBwbButterfly(on: root)
        addBwbStone(on: root)
        addBwbSoil(on: root)
        addBwbCloth(on: root)
        addBwbBase(on: root)
        addBwbShadow(on: root)
        polishSoftButterflyWeedBloomMaterials(on: root)
    }

    private static func addBwbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBwbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterflyWeedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwbStems(on root: SCNNode) {
        if root.childNode(withName: "htBwbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterflyWeedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBwbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterflyWeedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBwbBees(on root: SCNNode) {
        if root.childNode(withName: "htBwbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterflyWeedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwbDew(on root: SCNNode) {
        if root.childNode(withName: "htBwbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterflyWeedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBwbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBwbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterflyWeedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBwbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBwbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterflyWeedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwbStone(on root: SCNNode) {
        if root.childNode(withName: "htBwbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterflyWeedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBwbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBwbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwbBase(on root: SCNNode) {
        if root.childNode(withName: "htBwbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBwbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterflyWeedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
