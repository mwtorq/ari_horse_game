import SceneKit
import UIKit

/// Soft HT SoftUkrainianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUkrainianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQXBlooms(on: root)
        addBQXStems(on: root)
        addBQXLeaves(on: root)
        addBQXBees(on: root)
        addBQXDew(on: root)
        addBQXGrass(on: root)
        addBQXButterfly(on: root)
        addBQXStone(on: root)
        addBQXSoil(on: root)
        addBQXCloth(on: root)
        addBQXBase(on: root)
        addBQXShadow(on: root)
        polishSoftUkrainianTumblerMossCrestMaterials(on: root)
    }

    private static func addBQXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softUkrainianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQXStems(on root: SCNNode) {
        if root.childNode(withName: "htBQXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softUkrainianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softUkrainianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQXBees(on root: SCNNode) {
        if root.childNode(withName: "htBQXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softUkrainianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQXDew(on root: SCNNode) {
        if root.childNode(withName: "htBQXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softUkrainianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softUkrainianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softUkrainianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQXStone(on root: SCNNode) {
        if root.childNode(withName: "htBQXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softUkrainianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUkrainianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUkrainianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQXBase(on root: SCNNode) {
        if root.childNode(withName: "htBQXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUkrainianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUkrainianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUkrainianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
