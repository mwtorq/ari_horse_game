import SceneKit
import UIKit

/// Soft HT SoftHermitThrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHermitThrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIHBlooms(on: root)
        addBIHStems(on: root)
        addBIHLeaves(on: root)
        addBIHBees(on: root)
        addBIHDew(on: root)
        addBIHGrass(on: root)
        addBIHButterfly(on: root)
        addBIHStone(on: root)
        addBIHSoil(on: root)
        addBIHCloth(on: root)
        addBIHBase(on: root)
        addBIHShadow(on: root)
        polishSoftHermitThrushMossCrestMaterials(on: root)
    }

    private static func addBIHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHermitThrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIHStems(on root: SCNNode) {
        if root.childNode(withName: "htBIHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHermitThrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHermitThrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIHBees(on root: SCNNode) {
        if root.childNode(withName: "htBIHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHermitThrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIHDew(on root: SCNNode) {
        if root.childNode(withName: "htBIHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHermitThrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHermitThrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHermitThrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIHStone(on root: SCNNode) {
        if root.childNode(withName: "htBIHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHermitThrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHermitThrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHermitThrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIHBase(on root: SCNNode) {
        if root.childNode(withName: "htBIHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHermitThrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHermitThrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHermitThrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
