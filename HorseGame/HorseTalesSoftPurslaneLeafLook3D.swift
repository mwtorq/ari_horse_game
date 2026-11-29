import SceneKit
import UIKit

/// Soft HT SoftPurslaneLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurslaneLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPrlBlooms(on: root)
        addPrlStems(on: root)
        addPrlLeaves(on: root)
        addPrlBees(on: root)
        addPrlDew(on: root)
        addPrlGrass(on: root)
        addPrlButterfly(on: root)
        addPrlStone(on: root)
        addPrlSoil(on: root)
        addPrlCloth(on: root)
        addPrlBase(on: root)
        addPrlShadow(on: root)
        polishSoftPurslaneLeafMaterials(on: root)
    }

    private static func addPrlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPrlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurslaneLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrlStems(on root: SCNNode) {
        if root.childNode(withName: "htPrlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurslaneLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPrlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurslaneLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPrlBees(on root: SCNNode) {
        if root.childNode(withName: "htPrlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurslaneLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrlDew(on root: SCNNode) {
        if root.childNode(withName: "htPrlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurslaneLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPrlGrass(on root: SCNNode) {
        if root.childNode(withName: "htPrlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurslaneLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPrlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPrlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurslaneLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrlStone(on root: SCNNode) {
        if root.childNode(withName: "htPrlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurslaneLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrlSoil(on root: SCNNode) {
        if root.childNode(withName: "htPrlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurslaneLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrlCloth(on root: SCNNode) {
        if root.childNode(withName: "htPrlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurslaneLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrlBase(on root: SCNNode) {
        if root.childNode(withName: "htPrlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurslaneLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrlShadow(on root: SCNNode) {
        if root.childNode(withName: "htPrlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrlShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurslaneLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurslaneLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
