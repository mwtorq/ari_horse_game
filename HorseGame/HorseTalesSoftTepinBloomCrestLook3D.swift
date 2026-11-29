import SceneKit
import UIKit

/// Soft HT SoftTepinBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTepinBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSyyBlooms(on: root)
        addSyyStems(on: root)
        addSyyLeaves(on: root)
        addSyyBees(on: root)
        addSyyDew(on: root)
        addSyyGrass(on: root)
        addSyyButterfly(on: root)
        addSyyStone(on: root)
        addSyySoil(on: root)
        addSyyCloth(on: root)
        addSyyBase(on: root)
        addSyyShadow(on: root)
        polishSoftTepinBloomCrestMaterials(on: root)
    }

    private static func addSyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTepinBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyyStems(on root: SCNNode) {
        if root.childNode(withName: "htSyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTepinBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTepinBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSyyBees(on root: SCNNode) {
        if root.childNode(withName: "htSyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTepinBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyyDew(on root: SCNNode) {
        if root.childNode(withName: "htSyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTepinBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htSyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTepinBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTepinBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyyStone(on root: SCNNode) {
        if root.childNode(withName: "htSyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTepinBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSyySoil(on root: SCNNode) {
        if root.childNode(withName: "htSyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyySoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTepinBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htSyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTepinBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyyBase(on root: SCNNode) {
        if root.childNode(withName: "htSyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTepinBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htSyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyyShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTepinBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTepinBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
