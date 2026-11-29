import SceneKit
import UIKit

/// Soft HT SoftCzechTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCzechTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQYBlooms(on: root)
        addBQYStems(on: root)
        addBQYLeaves(on: root)
        addBQYBees(on: root)
        addBQYDew(on: root)
        addBQYGrass(on: root)
        addBQYButterfly(on: root)
        addBQYStone(on: root)
        addBQYSoil(on: root)
        addBQYCloth(on: root)
        addBQYBase(on: root)
        addBQYShadow(on: root)
        polishSoftCzechTumblerMossCrestMaterials(on: root)
    }

    private static func addBQYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCzechTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQYStems(on root: SCNNode) {
        if root.childNode(withName: "htBQYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCzechTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCzechTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQYBees(on root: SCNNode) {
        if root.childNode(withName: "htBQYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCzechTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQYDew(on root: SCNNode) {
        if root.childNode(withName: "htBQYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCzechTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCzechTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCzechTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQYStone(on root: SCNNode) {
        if root.childNode(withName: "htBQYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCzechTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCzechTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCzechTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQYBase(on root: SCNNode) {
        if root.childNode(withName: "htBQYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCzechTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCzechTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCzechTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
