import SceneKit
import UIKit

/// Soft HT SoftBlackEyedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackEyedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBylBlooms(on: root)
        addBylStems(on: root)
        addBylLeaves(on: root)
        addBylBees(on: root)
        addBylDew(on: root)
        addBylGrass(on: root)
        addBylButterfly(on: root)
        addBylStone(on: root)
        addBylSoil(on: root)
        addBylCloth(on: root)
        addBylBase(on: root)
        addBylShadow(on: root)
        polishSoftBlackEyedLeafMaterials(on: root)
    }

    private static func addBylBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBylBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackEyedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBylStems(on root: SCNNode) {
        if root.childNode(withName: "htBylStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackEyedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBylLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBylLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackEyedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBylBees(on root: SCNNode) {
        if root.childNode(withName: "htBylBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackEyedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBylDew(on root: SCNNode) {
        if root.childNode(withName: "htBylDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackEyedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBylGrass(on root: SCNNode) {
        if root.childNode(withName: "htBylGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackEyedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBylButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBylButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackEyedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBylStone(on root: SCNNode) {
        if root.childNode(withName: "htBylStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackEyedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBylSoil(on root: SCNNode) {
        if root.childNode(withName: "htBylSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBylCloth(on root: SCNNode) {
        if root.childNode(withName: "htBylCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBylBase(on root: SCNNode) {
        if root.childNode(withName: "htBylBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBylShadow(on root: SCNNode) {
        if root.childNode(withName: "htBylShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBylShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackEyedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
