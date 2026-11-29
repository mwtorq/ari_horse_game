import SceneKit
import UIKit

/// Soft HT SoftKingletNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKingletNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIXBlooms(on: root)
        addBIXStems(on: root)
        addBIXLeaves(on: root)
        addBIXBees(on: root)
        addBIXDew(on: root)
        addBIXGrass(on: root)
        addBIXButterfly(on: root)
        addBIXStone(on: root)
        addBIXSoil(on: root)
        addBIXCloth(on: root)
        addBIXBase(on: root)
        addBIXShadow(on: root)
        polishSoftKingletNestMossCrestMaterials(on: root)
    }

    private static func addBIXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKingletNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIXStems(on root: SCNNode) {
        if root.childNode(withName: "htBIXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKingletNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKingletNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIXBees(on root: SCNNode) {
        if root.childNode(withName: "htBIXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKingletNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIXDew(on root: SCNNode) {
        if root.childNode(withName: "htBIXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKingletNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKingletNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKingletNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIXStone(on root: SCNNode) {
        if root.childNode(withName: "htBIXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKingletNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKingletNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKingletNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIXBase(on root: SCNNode) {
        if root.childNode(withName: "htBIXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKingletNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKingletNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKingletNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
