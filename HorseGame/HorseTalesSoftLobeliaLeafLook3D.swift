import SceneKit
import UIKit

/// Soft HT SoftLobeliaLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLobeliaLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addLbfBlooms(on: root)
        addLbfStems(on: root)
        addLbfLeaves(on: root)
        addLbfBees(on: root)
        addLbfDew(on: root)
        addLbfGrass(on: root)
        addLbfButterfly(on: root)
        addLbfStone(on: root)
        addLbfSoil(on: root)
        addLbfCloth(on: root)
        addLbfBase(on: root)
        addLbfShadow(on: root)
        polishSoftLobeliaLeafMaterials(on: root)
    }

    private static func addLbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLobeliaLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbfStems(on root: SCNNode) {
        if root.childNode(withName: "htLbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLobeliaLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLobeliaLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbfBees(on root: SCNNode) {
        if root.childNode(withName: "htLbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLobeliaLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbfDew(on root: SCNNode) {
        if root.childNode(withName: "htLbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLobeliaLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLobeliaLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLobeliaLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbfStone(on root: SCNNode) {
        if root.childNode(withName: "htLbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLobeliaLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbfBase(on root: SCNNode) {
        if root.childNode(withName: "htLbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLobeliaLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
