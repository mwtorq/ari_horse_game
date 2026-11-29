import SceneKit
import UIKit

/// Soft HT SoftCloseContactPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCloseContactPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUKBlooms(on: root)
        addBUKStems(on: root)
        addBUKLeaves(on: root)
        addBUKBees(on: root)
        addBUKDew(on: root)
        addBUKGrass(on: root)
        addBUKButterfly(on: root)
        addBUKStone(on: root)
        addBUKSoil(on: root)
        addBUKCloth(on: root)
        addBUKBase(on: root)
        addBUKShadow(on: root)
        polishSoftCloseContactPadMossCrestMaterials(on: root)
    }

    private static func addBUKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCloseContactPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUKStems(on root: SCNNode) {
        if root.childNode(withName: "htBUKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCloseContactPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCloseContactPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUKBees(on root: SCNNode) {
        if root.childNode(withName: "htBUKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCloseContactPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUKDew(on root: SCNNode) {
        if root.childNode(withName: "htBUKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCloseContactPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCloseContactPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCloseContactPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUKStone(on root: SCNNode) {
        if root.childNode(withName: "htBUKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCloseContactPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCloseContactPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCloseContactPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUKBase(on root: SCNNode) {
        if root.childNode(withName: "htBUKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCloseContactPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCloseContactPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCloseContactPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
