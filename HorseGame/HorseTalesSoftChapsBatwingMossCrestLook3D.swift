import SceneKit
import UIKit

/// Soft HT SoftChapsBatwingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsBatwingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGHBlooms(on: root)
        addIGHStems(on: root)
        addIGHLeaves(on: root)
        addIGHBees(on: root)
        addIGHDew(on: root)
        addIGHGrass(on: root)
        addIGHButterfly(on: root)
        addIGHStone(on: root)
        addIGHSoil(on: root)
        addIGHCloth(on: root)
        addIGHBase(on: root)
        addIGHShadow(on: root)
        polishSoftChapsBatwingMossCrestMaterials(on: root)
    }

    private static func addIGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsBatwingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGHStems(on root: SCNNode) {
        if root.childNode(withName: "htIGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsBatwingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsBatwingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGHBees(on root: SCNNode) {
        if root.childNode(withName: "htIGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsBatwingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGHDew(on root: SCNNode) {
        if root.childNode(withName: "htIGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsBatwingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsBatwingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsBatwingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGHStone(on root: SCNNode) {
        if root.childNode(withName: "htIGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsBatwingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsBatwingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsBatwingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGHBase(on root: SCNNode) {
        if root.childNode(withName: "htIGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsBatwingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsBatwingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsBatwingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
