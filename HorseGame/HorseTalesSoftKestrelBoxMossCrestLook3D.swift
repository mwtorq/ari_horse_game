import SceneKit
import UIKit

/// Soft HT SoftKestrelBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKestrelBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGZBlooms(on: root)
        addBGZStems(on: root)
        addBGZLeaves(on: root)
        addBGZBees(on: root)
        addBGZDew(on: root)
        addBGZGrass(on: root)
        addBGZButterfly(on: root)
        addBGZStone(on: root)
        addBGZSoil(on: root)
        addBGZCloth(on: root)
        addBGZBase(on: root)
        addBGZShadow(on: root)
        polishSoftKestrelBoxMossCrestMaterials(on: root)
    }

    private static func addBGZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softKestrelBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGZStems(on root: SCNNode) {
        if root.childNode(withName: "htBGZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softKestrelBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softKestrelBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGZBees(on root: SCNNode) {
        if root.childNode(withName: "htBGZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softKestrelBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGZDew(on root: SCNNode) {
        if root.childNode(withName: "htBGZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softKestrelBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softKestrelBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softKestrelBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGZStone(on root: SCNNode) {
        if root.childNode(withName: "htBGZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softKestrelBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKestrelBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKestrelBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGZBase(on root: SCNNode) {
        if root.childNode(withName: "htBGZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKestrelBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKestrelBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKestrelBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
