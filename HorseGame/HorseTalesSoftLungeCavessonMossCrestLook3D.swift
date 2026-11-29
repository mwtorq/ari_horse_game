import SceneKit
import UIKit

/// Soft HT SoftLungeCavessonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungeCavessonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWXBlooms(on: root)
        addBWXStems(on: root)
        addBWXLeaves(on: root)
        addBWXBees(on: root)
        addBWXDew(on: root)
        addBWXGrass(on: root)
        addBWXButterfly(on: root)
        addBWXStone(on: root)
        addBWXSoil(on: root)
        addBWXCloth(on: root)
        addBWXBase(on: root)
        addBWXShadow(on: root)
        polishSoftLungeCavessonMossCrestMaterials(on: root)
    }

    private static func addBWXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungeCavessonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWXStems(on root: SCNNode) {
        if root.childNode(withName: "htBWXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungeCavessonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungeCavessonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWXBees(on root: SCNNode) {
        if root.childNode(withName: "htBWXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungeCavessonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWXDew(on root: SCNNode) {
        if root.childNode(withName: "htBWXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungeCavessonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungeCavessonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungeCavessonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWXStone(on root: SCNNode) {
        if root.childNode(withName: "htBWXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungeCavessonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLungeCavessonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLungeCavessonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWXBase(on root: SCNNode) {
        if root.childNode(withName: "htBWXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLungeCavessonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLungeCavessonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungeCavessonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
