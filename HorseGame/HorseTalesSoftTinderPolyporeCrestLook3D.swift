import SceneKit
import UIKit

/// Soft HT SoftTinderPolyporeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTinderPolyporeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEuuBlooms(on: root)
        addEuuStems(on: root)
        addEuuLeaves(on: root)
        addEuuBees(on: root)
        addEuuDew(on: root)
        addEuuGrass(on: root)
        addEuuButterfly(on: root)
        addEuuStone(on: root)
        addEuuSoil(on: root)
        addEuuCloth(on: root)
        addEuuBase(on: root)
        addEuuShadow(on: root)
        polishSoftTinderPolyporeCrestMaterials(on: root)
    }

    private static func addEuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTinderPolyporeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEuuStems(on root: SCNNode) {
        if root.childNode(withName: "htEuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTinderPolyporeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTinderPolyporeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEuuBees(on root: SCNNode) {
        if root.childNode(withName: "htEuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTinderPolyporeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEuuDew(on root: SCNNode) {
        if root.childNode(withName: "htEuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTinderPolyporeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htEuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTinderPolyporeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTinderPolyporeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEuuStone(on root: SCNNode) {
        if root.childNode(withName: "htEuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTinderPolyporeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htEuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTinderPolyporeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htEuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTinderPolyporeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEuuBase(on root: SCNNode) {
        if root.childNode(withName: "htEuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTinderPolyporeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htEuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEuuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTinderPolyporeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTinderPolyporeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
