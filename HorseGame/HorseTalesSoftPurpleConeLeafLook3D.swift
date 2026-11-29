import SceneKit
import UIKit

/// Soft HT SoftPurpleConeLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurpleConeLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPcfBlooms(on: root)
        addPcfStems(on: root)
        addPcfLeaves(on: root)
        addPcfBees(on: root)
        addPcfDew(on: root)
        addPcfGrass(on: root)
        addPcfButterfly(on: root)
        addPcfStone(on: root)
        addPcfSoil(on: root)
        addPcfCloth(on: root)
        addPcfBase(on: root)
        addPcfShadow(on: root)
        polishSoftPurpleConeLeafMaterials(on: root)
    }

    private static func addPcfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPcfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurpleConeLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcfStems(on root: SCNNode) {
        if root.childNode(withName: "htPcfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurpleConeLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPcfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPcfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurpleConeLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPcfBees(on root: SCNNode) {
        if root.childNode(withName: "htPcfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurpleConeLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcfDew(on root: SCNNode) {
        if root.childNode(withName: "htPcfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurpleConeLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPcfGrass(on root: SCNNode) {
        if root.childNode(withName: "htPcfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurpleConeLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPcfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPcfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurpleConeLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcfStone(on root: SCNNode) {
        if root.childNode(withName: "htPcfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurpleConeLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPcfSoil(on root: SCNNode) {
        if root.childNode(withName: "htPcfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcfCloth(on root: SCNNode) {
        if root.childNode(withName: "htPcfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcfBase(on root: SCNNode) {
        if root.childNode(withName: "htPcfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcfShadow(on root: SCNNode) {
        if root.childNode(withName: "htPcfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurpleConeLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
