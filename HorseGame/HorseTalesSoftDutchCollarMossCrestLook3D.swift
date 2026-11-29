import SceneKit
import UIKit

/// Soft HT SoftDutchCollarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDutchCollarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYHBlooms(on: root)
        addBYHStems(on: root)
        addBYHLeaves(on: root)
        addBYHBees(on: root)
        addBYHDew(on: root)
        addBYHGrass(on: root)
        addBYHButterfly(on: root)
        addBYHStone(on: root)
        addBYHSoil(on: root)
        addBYHCloth(on: root)
        addBYHBase(on: root)
        addBYHShadow(on: root)
        polishSoftDutchCollarMossCrestMaterials(on: root)
    }

    private static func addBYHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDutchCollarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYHStems(on root: SCNNode) {
        if root.childNode(withName: "htBYHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDutchCollarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDutchCollarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYHBees(on root: SCNNode) {
        if root.childNode(withName: "htBYHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDutchCollarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYHDew(on root: SCNNode) {
        if root.childNode(withName: "htBYHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDutchCollarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDutchCollarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDutchCollarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYHStone(on root: SCNNode) {
        if root.childNode(withName: "htBYHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDutchCollarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDutchCollarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDutchCollarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYHBase(on root: SCNNode) {
        if root.childNode(withName: "htBYHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDutchCollarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDutchCollarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDutchCollarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
