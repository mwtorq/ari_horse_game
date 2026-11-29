import SceneKit
import UIKit

/// Soft HT SoftRailNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRailNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLJBlooms(on: root)
        addBLJStems(on: root)
        addBLJLeaves(on: root)
        addBLJBees(on: root)
        addBLJDew(on: root)
        addBLJGrass(on: root)
        addBLJButterfly(on: root)
        addBLJStone(on: root)
        addBLJSoil(on: root)
        addBLJCloth(on: root)
        addBLJBase(on: root)
        addBLJShadow(on: root)
        polishSoftRailNestMossCrestMaterials(on: root)
    }

    private static func addBLJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRailNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLJStems(on root: SCNNode) {
        if root.childNode(withName: "htBLJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRailNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRailNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLJBees(on root: SCNNode) {
        if root.childNode(withName: "htBLJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRailNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLJDew(on root: SCNNode) {
        if root.childNode(withName: "htBLJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRailNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRailNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRailNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLJStone(on root: SCNNode) {
        if root.childNode(withName: "htBLJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRailNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRailNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRailNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLJBase(on root: SCNNode) {
        if root.childNode(withName: "htBLJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRailNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRailNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRailNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
