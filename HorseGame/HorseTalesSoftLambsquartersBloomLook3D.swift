import SceneKit
import UIKit

/// Soft HT SoftLambsquartersBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLambsquartersBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addLqbBlooms(on: root)
        addLqbStems(on: root)
        addLqbLeaves(on: root)
        addLqbBees(on: root)
        addLqbDew(on: root)
        addLqbGrass(on: root)
        addLqbButterfly(on: root)
        addLqbStone(on: root)
        addLqbSoil(on: root)
        addLqbCloth(on: root)
        addLqbBase(on: root)
        addLqbShadow(on: root)
        polishSoftLambsquartersBloomMaterials(on: root)
    }

    private static func addLqbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLqbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLambsquartersBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqbStems(on root: SCNNode) {
        if root.childNode(withName: "htLqbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLambsquartersBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLqbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLqbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLambsquartersBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLqbBees(on root: SCNNode) {
        if root.childNode(withName: "htLqbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLambsquartersBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqbDew(on root: SCNNode) {
        if root.childNode(withName: "htLqbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLambsquartersBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLqbGrass(on root: SCNNode) {
        if root.childNode(withName: "htLqbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLambsquartersBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLqbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLqbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLambsquartersBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqbStone(on root: SCNNode) {
        if root.childNode(withName: "htLqbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLambsquartersBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLqbSoil(on root: SCNNode) {
        if root.childNode(withName: "htLqbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLambsquartersBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqbCloth(on root: SCNNode) {
        if root.childNode(withName: "htLqbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLambsquartersBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqbBase(on root: SCNNode) {
        if root.childNode(withName: "htLqbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLambsquartersBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqbShadow(on root: SCNNode) {
        if root.childNode(withName: "htLqbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLambsquartersBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLambsquartersBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
