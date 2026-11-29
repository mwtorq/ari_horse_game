import SceneKit
import UIKit

/// Soft HT SoftButterflyWeedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterflyWeedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBwlBlooms(on: root)
        addBwlStems(on: root)
        addBwlLeaves(on: root)
        addBwlBees(on: root)
        addBwlDew(on: root)
        addBwlGrass(on: root)
        addBwlButterfly(on: root)
        addBwlStone(on: root)
        addBwlSoil(on: root)
        addBwlCloth(on: root)
        addBwlBase(on: root)
        addBwlShadow(on: root)
        polishSoftButterflyWeedLeafMaterials(on: root)
    }

    private static func addBwlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBwlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterflyWeedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwlStems(on root: SCNNode) {
        if root.childNode(withName: "htBwlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterflyWeedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBwlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterflyWeedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBwlBees(on root: SCNNode) {
        if root.childNode(withName: "htBwlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterflyWeedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwlDew(on root: SCNNode) {
        if root.childNode(withName: "htBwlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterflyWeedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBwlGrass(on root: SCNNode) {
        if root.childNode(withName: "htBwlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterflyWeedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBwlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBwlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterflyWeedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwlStone(on root: SCNNode) {
        if root.childNode(withName: "htBwlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterflyWeedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwlSoil(on root: SCNNode) {
        if root.childNode(withName: "htBwlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwlCloth(on root: SCNNode) {
        if root.childNode(withName: "htBwlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwlBase(on root: SCNNode) {
        if root.childNode(withName: "htBwlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwlShadow(on root: SCNNode) {
        if root.childNode(withName: "htBwlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterflyWeedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
