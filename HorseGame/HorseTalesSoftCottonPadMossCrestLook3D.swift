import SceneKit
import UIKit

/// Soft HT SoftCottonPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCottonPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDJBlooms(on: root)
        addBDJStems(on: root)
        addBDJLeaves(on: root)
        addBDJBees(on: root)
        addBDJDew(on: root)
        addBDJGrass(on: root)
        addBDJButterfly(on: root)
        addBDJStone(on: root)
        addBDJSoil(on: root)
        addBDJCloth(on: root)
        addBDJBase(on: root)
        addBDJShadow(on: root)
        polishSoftCottonPadMossCrestMaterials(on: root)
    }

    private static func addBDJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCottonPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDJStems(on root: SCNNode) {
        if root.childNode(withName: "htBDJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCottonPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCottonPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDJBees(on root: SCNNode) {
        if root.childNode(withName: "htBDJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCottonPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDJDew(on root: SCNNode) {
        if root.childNode(withName: "htBDJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCottonPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCottonPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCottonPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDJStone(on root: SCNNode) {
        if root.childNode(withName: "htBDJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCottonPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCottonPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCottonPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDJBase(on root: SCNNode) {
        if root.childNode(withName: "htBDJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCottonPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCottonPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCottonPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
