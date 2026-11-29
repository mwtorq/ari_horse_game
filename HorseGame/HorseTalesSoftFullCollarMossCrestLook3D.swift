import SceneKit
import UIKit

/// Soft HT SoftFullCollarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFullCollarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYKBlooms(on: root)
        addBYKStems(on: root)
        addBYKLeaves(on: root)
        addBYKBees(on: root)
        addBYKDew(on: root)
        addBYKGrass(on: root)
        addBYKButterfly(on: root)
        addBYKStone(on: root)
        addBYKSoil(on: root)
        addBYKCloth(on: root)
        addBYKBase(on: root)
        addBYKShadow(on: root)
        polishSoftFullCollarMossCrestMaterials(on: root)
    }

    private static func addBYKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFullCollarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYKStems(on root: SCNNode) {
        if root.childNode(withName: "htBYKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFullCollarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFullCollarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYKBees(on root: SCNNode) {
        if root.childNode(withName: "htBYKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFullCollarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYKDew(on root: SCNNode) {
        if root.childNode(withName: "htBYKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFullCollarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFullCollarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFullCollarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYKStone(on root: SCNNode) {
        if root.childNode(withName: "htBYKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFullCollarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFullCollarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFullCollarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYKBase(on root: SCNNode) {
        if root.childNode(withName: "htBYKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFullCollarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFullCollarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFullCollarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
