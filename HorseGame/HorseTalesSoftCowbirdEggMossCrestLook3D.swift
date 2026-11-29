import SceneKit
import UIKit

/// Soft HT SoftCowbirdEggMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCowbirdEggMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJEBlooms(on: root)
        addBJEStems(on: root)
        addBJELeaves(on: root)
        addBJEBees(on: root)
        addBJEDew(on: root)
        addBJEGrass(on: root)
        addBJEButterfly(on: root)
        addBJEStone(on: root)
        addBJESoil(on: root)
        addBJECloth(on: root)
        addBJEBase(on: root)
        addBJEShadow(on: root)
        polishSoftCowbirdEggMossCrestMaterials(on: root)
    }

    private static func addBJEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCowbirdEggMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJEStems(on root: SCNNode) {
        if root.childNode(withName: "htBJEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCowbirdEggMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCowbirdEggMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJEBees(on root: SCNNode) {
        if root.childNode(withName: "htBJEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCowbirdEggMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJEDew(on root: SCNNode) {
        if root.childNode(withName: "htBJEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCowbirdEggMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCowbirdEggMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCowbirdEggMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJEStone(on root: SCNNode) {
        if root.childNode(withName: "htBJEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCowbirdEggMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJESoil(on root: SCNNode) {
        if root.childNode(withName: "htBJESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCowbirdEggMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJECloth(on root: SCNNode) {
        if root.childNode(withName: "htBJECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCowbirdEggMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJEBase(on root: SCNNode) {
        if root.childNode(withName: "htBJEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCowbirdEggMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCowbirdEggMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCowbirdEggMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
