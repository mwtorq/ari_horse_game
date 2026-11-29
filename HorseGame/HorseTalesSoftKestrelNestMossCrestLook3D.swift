import SceneKit
import UIKit

/// Soft HT SoftKestrelNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKestrelNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJZBlooms(on: root)
        addBJZStems(on: root)
        addBJZLeaves(on: root)
        addBJZBees(on: root)
        addBJZDew(on: root)
        addBJZGrass(on: root)
        addBJZButterfly(on: root)
        addBJZStone(on: root)
        addBJZSoil(on: root)
        addBJZCloth(on: root)
        addBJZBase(on: root)
        addBJZShadow(on: root)
        polishSoftKestrelNestMossCrestMaterials(on: root)
    }

    private static func addBJZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softKestrelNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJZStems(on root: SCNNode) {
        if root.childNode(withName: "htBJZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softKestrelNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softKestrelNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJZBees(on root: SCNNode) {
        if root.childNode(withName: "htBJZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softKestrelNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJZDew(on root: SCNNode) {
        if root.childNode(withName: "htBJZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softKestrelNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softKestrelNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softKestrelNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJZStone(on root: SCNNode) {
        if root.childNode(withName: "htBJZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softKestrelNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKestrelNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKestrelNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJZBase(on root: SCNNode) {
        if root.childNode(withName: "htBJZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKestrelNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKestrelNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKestrelNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
