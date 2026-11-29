import SceneKit
import UIKit

/// Soft HT SoftKilldeerNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKilldeerNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLEBlooms(on: root)
        addBLEStems(on: root)
        addBLELeaves(on: root)
        addBLEBees(on: root)
        addBLEDew(on: root)
        addBLEGrass(on: root)
        addBLEButterfly(on: root)
        addBLEStone(on: root)
        addBLESoil(on: root)
        addBLECloth(on: root)
        addBLEBase(on: root)
        addBLEShadow(on: root)
        polishSoftKilldeerNestMossCrestMaterials(on: root)
    }

    private static func addBLEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKilldeerNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLEStems(on root: SCNNode) {
        if root.childNode(withName: "htBLEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKilldeerNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKilldeerNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLEBees(on root: SCNNode) {
        if root.childNode(withName: "htBLEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKilldeerNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLEDew(on root: SCNNode) {
        if root.childNode(withName: "htBLEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKilldeerNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKilldeerNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKilldeerNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLEStone(on root: SCNNode) {
        if root.childNode(withName: "htBLEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKilldeerNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLESoil(on root: SCNNode) {
        if root.childNode(withName: "htBLESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKilldeerNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLECloth(on root: SCNNode) {
        if root.childNode(withName: "htBLECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKilldeerNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLEBase(on root: SCNNode) {
        if root.childNode(withName: "htBLEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKilldeerNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKilldeerNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKilldeerNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
