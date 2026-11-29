import SceneKit
import UIKit

/// Soft HT SoftButterflyWeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterflyWeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBwcBlooms(on: root)
        addBwcStems(on: root)
        addBwcLeaves(on: root)
        addBwcBees(on: root)
        addBwcDew(on: root)
        addBwcGrass(on: root)
        addBwcButterfly(on: root)
        addBwcStone(on: root)
        addBwcSoil(on: root)
        addBwcCloth(on: root)
        addBwcBase(on: root)
        addBwcShadow(on: root)
        polishSoftButterflyWeedCrestMaterials(on: root)
    }

    private static func addBwcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBwcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterflyWeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwcStems(on root: SCNNode) {
        if root.childNode(withName: "htBwcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterflyWeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBwcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterflyWeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBwcBees(on root: SCNNode) {
        if root.childNode(withName: "htBwcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterflyWeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwcDew(on root: SCNNode) {
        if root.childNode(withName: "htBwcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterflyWeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBwcGrass(on root: SCNNode) {
        if root.childNode(withName: "htBwcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterflyWeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBwcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBwcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterflyWeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwcStone(on root: SCNNode) {
        if root.childNode(withName: "htBwcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterflyWeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwcSoil(on root: SCNNode) {
        if root.childNode(withName: "htBwcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwcCloth(on root: SCNNode) {
        if root.childNode(withName: "htBwcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwcBase(on root: SCNNode) {
        if root.childNode(withName: "htBwcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwcShadow(on root: SCNNode) {
        if root.childNode(withName: "htBwcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwcShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterflyWeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
