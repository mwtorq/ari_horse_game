import SceneKit
import UIKit

/// Soft HT SoftSowThistleLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSowThistleLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSwfBlooms(on: root)
        addSwfStems(on: root)
        addSwfLeaves(on: root)
        addSwfBees(on: root)
        addSwfDew(on: root)
        addSwfGrass(on: root)
        addSwfButterfly(on: root)
        addSwfStone(on: root)
        addSwfSoil(on: root)
        addSwfCloth(on: root)
        addSwfBase(on: root)
        addSwfShadow(on: root)
        polishSoftSowThistleLeafMaterials(on: root)
    }

    private static func addSwfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSowThistleLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwfStems(on root: SCNNode) {
        if root.childNode(withName: "htSwfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSowThistleLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSowThistleLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwfBees(on root: SCNNode) {
        if root.childNode(withName: "htSwfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSowThistleLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwfDew(on root: SCNNode) {
        if root.childNode(withName: "htSwfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSowThistleLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwfGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSowThistleLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSowThistleLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwfStone(on root: SCNNode) {
        if root.childNode(withName: "htSwfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSowThistleLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwfSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSowThistleLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwfCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSowThistleLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwfBase(on root: SCNNode) {
        if root.childNode(withName: "htSwfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSowThistleLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwfShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSowThistleLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSowThistleLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
