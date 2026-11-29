import SceneKit
import UIKit

/// Soft HT SoftArthoniaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArthoniaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAruBlooms(on: root)
        addAruStems(on: root)
        addAruLeaves(on: root)
        addAruBees(on: root)
        addAruDew(on: root)
        addAruGrass(on: root)
        addAruButterfly(on: root)
        addAruStone(on: root)
        addAruSoil(on: root)
        addAruCloth(on: root)
        addAruBase(on: root)
        addAruShadow(on: root)
        polishSoftArthoniaCrestMaterials(on: root)
    }

    private static func addAruBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAruBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softArthoniaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAruStems(on root: SCNNode) {
        if root.childNode(withName: "htAruStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softArthoniaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAruLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAruLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softArthoniaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAruBees(on root: SCNNode) {
        if root.childNode(withName: "htAruBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softArthoniaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAruDew(on root: SCNNode) {
        if root.childNode(withName: "htAruDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softArthoniaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAruGrass(on root: SCNNode) {
        if root.childNode(withName: "htAruGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softArthoniaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAruButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAruButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softArthoniaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAruStone(on root: SCNNode) {
        if root.childNode(withName: "htAruStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softArthoniaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAruSoil(on root: SCNNode) {
        if root.childNode(withName: "htAruSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArthoniaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAruCloth(on root: SCNNode) {
        if root.childNode(withName: "htAruCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArthoniaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAruBase(on root: SCNNode) {
        if root.childNode(withName: "htAruBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArthoniaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAruShadow(on root: SCNNode) {
        if root.childNode(withName: "htAruShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAruShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArthoniaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArthoniaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
