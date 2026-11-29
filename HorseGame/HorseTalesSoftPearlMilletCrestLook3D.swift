import SceneKit
import UIKit

/// Soft HT SoftPearlMilletCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPearlMilletCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHhhBlooms(on: root)
        addHhhStems(on: root)
        addHhhLeaves(on: root)
        addHhhBees(on: root)
        addHhhDew(on: root)
        addHhhGrass(on: root)
        addHhhButterfly(on: root)
        addHhhStone(on: root)
        addHhhSoil(on: root)
        addHhhCloth(on: root)
        addHhhBase(on: root)
        addHhhShadow(on: root)
        polishSoftPearlMilletCrestMaterials(on: root)
    }

    private static func addHhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPearlMilletCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhhStems(on root: SCNNode) {
        if root.childNode(withName: "htHhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPearlMilletCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPearlMilletCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHhhBees(on root: SCNNode) {
        if root.childNode(withName: "htHhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPearlMilletCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhhDew(on root: SCNNode) {
        if root.childNode(withName: "htHhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPearlMilletCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htHhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPearlMilletCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPearlMilletCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhhStone(on root: SCNNode) {
        if root.childNode(withName: "htHhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPearlMilletCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htHhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPearlMilletCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htHhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPearlMilletCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHhhBase(on root: SCNNode) {
        if root.childNode(withName: "htHhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPearlMilletCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htHhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhhShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPearlMilletCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPearlMilletCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
