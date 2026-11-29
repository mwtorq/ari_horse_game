import SceneKit
import UIKit

/// Soft HT SoftSmartweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmartweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSmdBlooms(on: root)
        addSmdStems(on: root)
        addSmdLeaves(on: root)
        addSmdBees(on: root)
        addSmdDew(on: root)
        addSmdGrass(on: root)
        addSmdButterfly(on: root)
        addSmdStone(on: root)
        addSmdSoil(on: root)
        addSmdCloth(on: root)
        addSmdBase(on: root)
        addSmdShadow(on: root)
        polishSoftSmartweedLeafMaterials(on: root)
    }

    private static func addSmdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmartweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmdStems(on root: SCNNode) {
        if root.childNode(withName: "htSmdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmartweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmartweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmdBees(on root: SCNNode) {
        if root.childNode(withName: "htSmdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmartweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmdDew(on root: SCNNode) {
        if root.childNode(withName: "htSmdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmartweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmdGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmartweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmartweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmdStone(on root: SCNNode) {
        if root.childNode(withName: "htSmdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmartweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmdSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSmartweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmdCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSmartweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmdBase(on root: SCNNode) {
        if root.childNode(withName: "htSmdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSmartweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmdShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmdShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSmartweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmartweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
