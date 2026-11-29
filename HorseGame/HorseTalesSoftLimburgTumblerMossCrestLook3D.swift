import SceneKit
import UIKit

/// Soft HT SoftLimburgTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLimburgTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSHBlooms(on: root)
        addBSHStems(on: root)
        addBSHLeaves(on: root)
        addBSHBees(on: root)
        addBSHDew(on: root)
        addBSHGrass(on: root)
        addBSHButterfly(on: root)
        addBSHStone(on: root)
        addBSHSoil(on: root)
        addBSHCloth(on: root)
        addBSHBase(on: root)
        addBSHShadow(on: root)
        polishSoftLimburgTumblerMossCrestMaterials(on: root)
    }

    private static func addBSHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLimburgTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSHStems(on root: SCNNode) {
        if root.childNode(withName: "htBSHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLimburgTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLimburgTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSHBees(on root: SCNNode) {
        if root.childNode(withName: "htBSHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLimburgTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSHDew(on root: SCNNode) {
        if root.childNode(withName: "htBSHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLimburgTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLimburgTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLimburgTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSHStone(on root: SCNNode) {
        if root.childNode(withName: "htBSHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLimburgTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLimburgTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLimburgTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSHBase(on root: SCNNode) {
        if root.childNode(withName: "htBSHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLimburgTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLimburgTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLimburgTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
