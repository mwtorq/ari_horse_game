import SceneKit
import UIKit

/// Soft HT SoftSowThistleBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSowThistleBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSwbBlooms(on: root)
        addSwbStems(on: root)
        addSwbLeaves(on: root)
        addSwbBees(on: root)
        addSwbDew(on: root)
        addSwbGrass(on: root)
        addSwbButterfly(on: root)
        addSwbStone(on: root)
        addSwbSoil(on: root)
        addSwbCloth(on: root)
        addSwbBase(on: root)
        addSwbShadow(on: root)
        polishSoftSowThistleBloomMaterials(on: root)
    }

    private static func addSwbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSowThistleBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwbStems(on root: SCNNode) {
        if root.childNode(withName: "htSwbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSowThistleBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSowThistleBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwbBees(on root: SCNNode) {
        if root.childNode(withName: "htSwbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSowThistleBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwbDew(on root: SCNNode) {
        if root.childNode(withName: "htSwbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSowThistleBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSowThistleBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSowThistleBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwbStone(on root: SCNNode) {
        if root.childNode(withName: "htSwbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSowThistleBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSowThistleBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSowThistleBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwbBase(on root: SCNNode) {
        if root.childNode(withName: "htSwbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSowThistleBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSowThistleBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSowThistleBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
