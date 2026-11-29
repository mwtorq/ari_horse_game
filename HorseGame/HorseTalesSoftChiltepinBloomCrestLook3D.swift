import SceneKit
import UIKit

/// Soft HT SoftChiltepinBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiltepinBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRyyBlooms(on: root)
        addRyyStems(on: root)
        addRyyLeaves(on: root)
        addRyyBees(on: root)
        addRyyDew(on: root)
        addRyyGrass(on: root)
        addRyyButterfly(on: root)
        addRyyStone(on: root)
        addRyySoil(on: root)
        addRyyCloth(on: root)
        addRyyBase(on: root)
        addRyyShadow(on: root)
        polishSoftChiltepinBloomCrestMaterials(on: root)
    }

    private static func addRyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiltepinBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyyStems(on root: SCNNode) {
        if root.childNode(withName: "htRyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiltepinBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiltepinBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRyyBees(on root: SCNNode) {
        if root.childNode(withName: "htRyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiltepinBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyyDew(on root: SCNNode) {
        if root.childNode(withName: "htRyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiltepinBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htRyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiltepinBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiltepinBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyyStone(on root: SCNNode) {
        if root.childNode(withName: "htRyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiltepinBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRyySoil(on root: SCNNode) {
        if root.childNode(withName: "htRyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyySoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiltepinBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htRyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiltepinBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyyBase(on root: SCNNode) {
        if root.childNode(withName: "htRyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiltepinBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htRyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyyShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiltepinBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiltepinBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
