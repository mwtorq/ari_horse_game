import SceneKit
import UIKit

/// Soft HT SoftPimentoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPimentoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPimBlooms(on: root)
        addPimStems(on: root)
        addPimLeaves(on: root)
        addPimBees(on: root)
        addPimDew(on: root)
        addPimGrass(on: root)
        addPimButterfly(on: root)
        addPimStone(on: root)
        addPimSoil(on: root)
        addPimCloth(on: root)
        addPimBase(on: root)
        addPimShadow(on: root)
        polishSoftPimentoCrestMaterials(on: root)
    }

    private static func addPimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPimentoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPimStems(on root: SCNNode) {
        if root.childNode(withName: "htPimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPimentoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPimentoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPimBees(on root: SCNNode) {
        if root.childNode(withName: "htPimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPimentoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPimDew(on root: SCNNode) {
        if root.childNode(withName: "htPimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPimentoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPimGrass(on root: SCNNode) {
        if root.childNode(withName: "htPimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPimentoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPimentoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPimStone(on root: SCNNode) {
        if root.childNode(withName: "htPimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPimentoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPimSoil(on root: SCNNode) {
        if root.childNode(withName: "htPimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPimentoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPimCloth(on root: SCNNode) {
        if root.childNode(withName: "htPimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPimentoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPimBase(on root: SCNNode) {
        if root.childNode(withName: "htPimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPimentoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPimShadow(on root: SCNNode) {
        if root.childNode(withName: "htPimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPimShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPimentoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPimentoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
