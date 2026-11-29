import SceneKit
import UIKit

/// Soft HT SoftBhutBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBhutBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOyyBlooms(on: root)
        addOyyStems(on: root)
        addOyyLeaves(on: root)
        addOyyBees(on: root)
        addOyyDew(on: root)
        addOyyGrass(on: root)
        addOyyButterfly(on: root)
        addOyyStone(on: root)
        addOyySoil(on: root)
        addOyyCloth(on: root)
        addOyyBase(on: root)
        addOyyShadow(on: root)
        polishSoftBhutBloomCrestMaterials(on: root)
    }

    private static func addOyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBhutBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOyyStems(on root: SCNNode) {
        if root.childNode(withName: "htOyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBhutBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBhutBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOyyBees(on root: SCNNode) {
        if root.childNode(withName: "htOyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBhutBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOyyDew(on root: SCNNode) {
        if root.childNode(withName: "htOyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBhutBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htOyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBhutBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBhutBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOyyStone(on root: SCNNode) {
        if root.childNode(withName: "htOyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBhutBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOyySoil(on root: SCNNode) {
        if root.childNode(withName: "htOyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyySoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBhutBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htOyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBhutBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOyyBase(on root: SCNNode) {
        if root.childNode(withName: "htOyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBhutBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htOyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOyyShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBhutBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBhutBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
