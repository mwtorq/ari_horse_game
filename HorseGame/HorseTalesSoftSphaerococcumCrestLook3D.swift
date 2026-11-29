import SceneKit
import UIKit

/// Soft HT SoftSphaerococcumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSphaerococcumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZkkBlooms(on: root)
        addZkkStems(on: root)
        addZkkLeaves(on: root)
        addZkkBees(on: root)
        addZkkDew(on: root)
        addZkkGrass(on: root)
        addZkkButterfly(on: root)
        addZkkStone(on: root)
        addZkkSoil(on: root)
        addZkkCloth(on: root)
        addZkkBase(on: root)
        addZkkShadow(on: root)
        polishSoftSphaerococcumCrestMaterials(on: root)
    }

    private static func addZkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSphaerococcumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkkStems(on root: SCNNode) {
        if root.childNode(withName: "htZkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSphaerococcumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSphaerococcumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZkkBees(on root: SCNNode) {
        if root.childNode(withName: "htZkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSphaerococcumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkkDew(on root: SCNNode) {
        if root.childNode(withName: "htZkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSphaerococcumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htZkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSphaerococcumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSphaerococcumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkkStone(on root: SCNNode) {
        if root.childNode(withName: "htZkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSphaerococcumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htZkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSphaerococcumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htZkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSphaerococcumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkkBase(on root: SCNNode) {
        if root.childNode(withName: "htZkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSphaerococcumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htZkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkkShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSphaerococcumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSphaerococcumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
