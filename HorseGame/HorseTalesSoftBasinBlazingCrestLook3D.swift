import SceneKit
import UIKit

/// Soft HT SoftBasinBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasinBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBsnBlooms(on: root)
        addBsnStems(on: root)
        addBsnLeaves(on: root)
        addBsnBees(on: root)
        addBsnDew(on: root)
        addBsnGrass(on: root)
        addBsnButterfly(on: root)
        addBsnStone(on: root)
        addBsnSoil(on: root)
        addBsnCloth(on: root)
        addBsnBase(on: root)
        addBsnShadow(on: root)
        polishSoftBasinBlazingCrestMaterials(on: root)
    }

    private static func addBsnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBsnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasinBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsnStems(on root: SCNNode) {
        if root.childNode(withName: "htBsnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasinBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBsnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasinBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBsnBees(on root: SCNNode) {
        if root.childNode(withName: "htBsnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasinBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsnDew(on root: SCNNode) {
        if root.childNode(withName: "htBsnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasinBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBsnGrass(on root: SCNNode) {
        if root.childNode(withName: "htBsnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasinBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBsnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBsnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasinBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsnStone(on root: SCNNode) {
        if root.childNode(withName: "htBsnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasinBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsnSoil(on root: SCNNode) {
        if root.childNode(withName: "htBsnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBasinBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsnCloth(on root: SCNNode) {
        if root.childNode(withName: "htBsnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBasinBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsnBase(on root: SCNNode) {
        if root.childNode(withName: "htBsnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBasinBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsnShadow(on root: SCNNode) {
        if root.childNode(withName: "htBsnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsnShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBasinBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasinBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
