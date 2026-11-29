import SceneKit
import UIKit

/// Soft HT SoftBeardedToothCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeardedToothCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBefBlooms(on: root)
        addBefStems(on: root)
        addBefLeaves(on: root)
        addBefBees(on: root)
        addBefDew(on: root)
        addBefGrass(on: root)
        addBefButterfly(on: root)
        addBefStone(on: root)
        addBefSoil(on: root)
        addBefCloth(on: root)
        addBefBase(on: root)
        addBefShadow(on: root)
        polishSoftBeardedToothCrestMaterials(on: root)
    }

    private static func addBefBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBefBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeardedToothCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBefStems(on root: SCNNode) {
        if root.childNode(withName: "htBefStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeardedToothCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBefLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBefLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeardedToothCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBefBees(on root: SCNNode) {
        if root.childNode(withName: "htBefBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeardedToothCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBefDew(on root: SCNNode) {
        if root.childNode(withName: "htBefDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeardedToothCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBefGrass(on root: SCNNode) {
        if root.childNode(withName: "htBefGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeardedToothCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBefButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBefButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeardedToothCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBefStone(on root: SCNNode) {
        if root.childNode(withName: "htBefStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeardedToothCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBefSoil(on root: SCNNode) {
        if root.childNode(withName: "htBefSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeardedToothCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBefCloth(on root: SCNNode) {
        if root.childNode(withName: "htBefCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeardedToothCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBefBase(on root: SCNNode) {
        if root.childNode(withName: "htBefBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeardedToothCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBefShadow(on root: SCNNode) {
        if root.childNode(withName: "htBefShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBefShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeardedToothCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeardedToothCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
