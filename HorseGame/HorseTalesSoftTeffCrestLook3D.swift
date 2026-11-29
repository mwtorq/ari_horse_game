import SceneKit
import UIKit

/// Soft HT SoftTeffCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeffCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKhhBlooms(on: root)
        addKhhStems(on: root)
        addKhhLeaves(on: root)
        addKhhBees(on: root)
        addKhhDew(on: root)
        addKhhGrass(on: root)
        addKhhButterfly(on: root)
        addKhhStone(on: root)
        addKhhSoil(on: root)
        addKhhCloth(on: root)
        addKhhBase(on: root)
        addKhhShadow(on: root)
        polishSoftTeffCrestMaterials(on: root)
    }

    private static func addKhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeffCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKhhStems(on root: SCNNode) {
        if root.childNode(withName: "htKhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeffCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeffCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKhhBees(on root: SCNNode) {
        if root.childNode(withName: "htKhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeffCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKhhDew(on root: SCNNode) {
        if root.childNode(withName: "htKhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeffCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htKhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeffCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeffCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKhhStone(on root: SCNNode) {
        if root.childNode(withName: "htKhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeffCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htKhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTeffCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htKhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTeffCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKhhBase(on root: SCNNode) {
        if root.childNode(withName: "htKhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTeffCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htKhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhhShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTeffCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeffCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
