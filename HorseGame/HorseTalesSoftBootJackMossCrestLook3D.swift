import SceneKit
import UIKit

/// Soft HT SoftBootJackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootJackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEHBlooms(on: root)
        addBEHStems(on: root)
        addBEHLeaves(on: root)
        addBEHBees(on: root)
        addBEHDew(on: root)
        addBEHGrass(on: root)
        addBEHButterfly(on: root)
        addBEHStone(on: root)
        addBEHSoil(on: root)
        addBEHCloth(on: root)
        addBEHBase(on: root)
        addBEHShadow(on: root)
        polishSoftBootJackMossCrestMaterials(on: root)
    }

    private static func addBEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootJackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEHStems(on root: SCNNode) {
        if root.childNode(withName: "htBEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootJackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootJackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEHBees(on root: SCNNode) {
        if root.childNode(withName: "htBEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootJackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEHDew(on root: SCNNode) {
        if root.childNode(withName: "htBEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootJackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootJackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootJackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEHStone(on root: SCNNode) {
        if root.childNode(withName: "htBEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootJackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootJackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootJackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEHBase(on root: SCNNode) {
        if root.childNode(withName: "htBEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootJackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootJackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootJackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
