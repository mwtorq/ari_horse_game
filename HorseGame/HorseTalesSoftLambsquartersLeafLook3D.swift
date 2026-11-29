import SceneKit
import UIKit

/// Soft HT SoftLambsquartersLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLambsquartersLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addLqlBlooms(on: root)
        addLqlStems(on: root)
        addLqlLeaves(on: root)
        addLqlBees(on: root)
        addLqlDew(on: root)
        addLqlGrass(on: root)
        addLqlButterfly(on: root)
        addLqlStone(on: root)
        addLqlSoil(on: root)
        addLqlCloth(on: root)
        addLqlBase(on: root)
        addLqlShadow(on: root)
        polishSoftLambsquartersLeafMaterials(on: root)
    }

    private static func addLqlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLqlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLambsquartersLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqlStems(on root: SCNNode) {
        if root.childNode(withName: "htLqlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLambsquartersLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLqlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLqlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLambsquartersLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLqlBees(on root: SCNNode) {
        if root.childNode(withName: "htLqlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLambsquartersLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqlDew(on root: SCNNode) {
        if root.childNode(withName: "htLqlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLambsquartersLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLqlGrass(on root: SCNNode) {
        if root.childNode(withName: "htLqlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLambsquartersLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLqlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLqlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLambsquartersLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqlStone(on root: SCNNode) {
        if root.childNode(withName: "htLqlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLambsquartersLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLqlSoil(on root: SCNNode) {
        if root.childNode(withName: "htLqlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLambsquartersLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqlCloth(on root: SCNNode) {
        if root.childNode(withName: "htLqlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLambsquartersLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqlBase(on root: SCNNode) {
        if root.childNode(withName: "htLqlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLambsquartersLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqlShadow(on root: SCNNode) {
        if root.childNode(withName: "htLqlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqlShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLambsquartersLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLambsquartersLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
