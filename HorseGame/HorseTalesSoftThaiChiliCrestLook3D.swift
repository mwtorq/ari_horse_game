import SceneKit
import UIKit

/// Soft HT SoftThaiChiliCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThaiChiliCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addThdBlooms(on: root)
        addThdStems(on: root)
        addThdLeaves(on: root)
        addThdBees(on: root)
        addThdDew(on: root)
        addThdGrass(on: root)
        addThdButterfly(on: root)
        addThdStone(on: root)
        addThdSoil(on: root)
        addThdCloth(on: root)
        addThdBase(on: root)
        addThdShadow(on: root)
        polishSoftThaiChiliCrestMaterials(on: root)
    }

    private static func addThdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softThaiChiliCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThdStems(on root: SCNNode) {
        if root.childNode(withName: "htThdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softThaiChiliCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softThaiChiliCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThdBees(on root: SCNNode) {
        if root.childNode(withName: "htThdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softThaiChiliCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThdDew(on root: SCNNode) {
        if root.childNode(withName: "htThdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softThaiChiliCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThdGrass(on root: SCNNode) {
        if root.childNode(withName: "htThdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softThaiChiliCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softThaiChiliCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThdStone(on root: SCNNode) {
        if root.childNode(withName: "htThdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softThaiChiliCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThdSoil(on root: SCNNode) {
        if root.childNode(withName: "htThdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThaiChiliCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThdCloth(on root: SCNNode) {
        if root.childNode(withName: "htThdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThaiChiliCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThdBase(on root: SCNNode) {
        if root.childNode(withName: "htThdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThaiChiliCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThdShadow(on root: SCNNode) {
        if root.childNode(withName: "htThdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThdShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThaiChiliCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThaiChiliCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
