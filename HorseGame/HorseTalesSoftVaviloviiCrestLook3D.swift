import SceneKit
import UIKit

/// Soft HT SoftVaviloviiCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVaviloviiCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBkkBlooms(on: root)
        addBkkStems(on: root)
        addBkkLeaves(on: root)
        addBkkBees(on: root)
        addBkkDew(on: root)
        addBkkGrass(on: root)
        addBkkButterfly(on: root)
        addBkkStone(on: root)
        addBkkSoil(on: root)
        addBkkCloth(on: root)
        addBkkBase(on: root)
        addBkkShadow(on: root)
        polishSoftVaviloviiCrestMaterials(on: root)
    }

    private static func addBkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVaviloviiCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkkStems(on root: SCNNode) {
        if root.childNode(withName: "htBkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVaviloviiCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVaviloviiCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBkkBees(on root: SCNNode) {
        if root.childNode(withName: "htBkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVaviloviiCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkkDew(on root: SCNNode) {
        if root.childNode(withName: "htBkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVaviloviiCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htBkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVaviloviiCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVaviloviiCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkkStone(on root: SCNNode) {
        if root.childNode(withName: "htBkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVaviloviiCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htBkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVaviloviiCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htBkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVaviloviiCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkkBase(on root: SCNNode) {
        if root.childNode(withName: "htBkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVaviloviiCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htBkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkkShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVaviloviiCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVaviloviiCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
