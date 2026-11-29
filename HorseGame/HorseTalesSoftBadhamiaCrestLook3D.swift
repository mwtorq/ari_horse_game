import SceneKit
import UIKit

/// Soft HT SoftBadhamiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadhamiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKixBlooms(on: root)
        addKixStems(on: root)
        addKixLeaves(on: root)
        addKixBees(on: root)
        addKixDew(on: root)
        addKixGrass(on: root)
        addKixButterfly(on: root)
        addKixStone(on: root)
        addKixSoil(on: root)
        addKixCloth(on: root)
        addKixBase(on: root)
        addKixShadow(on: root)
        polishSoftBadhamiaCrestMaterials(on: root)
    }

    private static func addKixBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKixBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadhamiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKixStems(on root: SCNNode) {
        if root.childNode(withName: "htKixStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadhamiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKixLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKixLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadhamiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKixBees(on root: SCNNode) {
        if root.childNode(withName: "htKixBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadhamiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKixDew(on root: SCNNode) {
        if root.childNode(withName: "htKixDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadhamiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKixGrass(on root: SCNNode) {
        if root.childNode(withName: "htKixGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadhamiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKixButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKixButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadhamiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKixStone(on root: SCNNode) {
        if root.childNode(withName: "htKixStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadhamiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKixSoil(on root: SCNNode) {
        if root.childNode(withName: "htKixSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadhamiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKixCloth(on root: SCNNode) {
        if root.childNode(withName: "htKixCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadhamiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKixBase(on root: SCNNode) {
        if root.childNode(withName: "htKixBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadhamiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKixShadow(on root: SCNNode) {
        if root.childNode(withName: "htKixShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKixShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadhamiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadhamiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
