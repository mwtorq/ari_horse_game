import SceneKit
import UIKit

/// Soft HT SoftBurgundyTruffleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBurgundyTruffleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBurBlooms(on: root)
        addBurStems(on: root)
        addBurLeaves(on: root)
        addBurBees(on: root)
        addBurDew(on: root)
        addBurGrass(on: root)
        addBurButterfly(on: root)
        addBurStone(on: root)
        addBurSoil(on: root)
        addBurCloth(on: root)
        addBurBase(on: root)
        addBurShadow(on: root)
        polishSoftBurgundyTruffleCrestMaterials(on: root)
    }

    private static func addBurBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBurBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBurgundyTruffleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBurStems(on root: SCNNode) {
        if root.childNode(withName: "htBurStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBurgundyTruffleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBurLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBurLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBurgundyTruffleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBurBees(on root: SCNNode) {
        if root.childNode(withName: "htBurBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBurgundyTruffleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBurDew(on root: SCNNode) {
        if root.childNode(withName: "htBurDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBurgundyTruffleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBurGrass(on root: SCNNode) {
        if root.childNode(withName: "htBurGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBurgundyTruffleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBurButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBurButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBurgundyTruffleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBurStone(on root: SCNNode) {
        if root.childNode(withName: "htBurStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBurgundyTruffleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBurSoil(on root: SCNNode) {
        if root.childNode(withName: "htBurSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurgundyTruffleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBurCloth(on root: SCNNode) {
        if root.childNode(withName: "htBurCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurgundyTruffleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBurBase(on root: SCNNode) {
        if root.childNode(withName: "htBurBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurgundyTruffleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBurShadow(on root: SCNNode) {
        if root.childNode(withName: "htBurShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBurShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurgundyTruffleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBurgundyTruffleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
