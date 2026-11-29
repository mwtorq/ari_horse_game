import SceneKit
import UIKit

/// Soft HT SoftCockleburLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCockleburLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCbfBlooms(on: root)
        addCbfStems(on: root)
        addCbfLeaves(on: root)
        addCbfBees(on: root)
        addCbfDew(on: root)
        addCbfGrass(on: root)
        addCbfButterfly(on: root)
        addCbfStone(on: root)
        addCbfSoil(on: root)
        addCbfCloth(on: root)
        addCbfBase(on: root)
        addCbfShadow(on: root)
        polishSoftCockleburLeafMaterials(on: root)
    }

    private static func addCbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCockleburLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbfStems(on root: SCNNode) {
        if root.childNode(withName: "htCbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCockleburLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCockleburLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbfBees(on root: SCNNode) {
        if root.childNode(withName: "htCbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCockleburLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbfDew(on root: SCNNode) {
        if root.childNode(withName: "htCbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCockleburLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCockleburLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCockleburLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbfStone(on root: SCNNode) {
        if root.childNode(withName: "htCbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCockleburLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCockleburLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCockleburLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbfBase(on root: SCNNode) {
        if root.childNode(withName: "htCbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCockleburLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCockleburLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCockleburLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
