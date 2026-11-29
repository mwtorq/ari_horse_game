import SceneKit
import UIKit

/// Soft HT SoftLipSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLEBlooms(on: root)
        addKLEStems(on: root)
        addKLELeaves(on: root)
        addKLEBees(on: root)
        addKLEDew(on: root)
        addKLEGrass(on: root)
        addKLEButterfly(on: root)
        addKLEStone(on: root)
        addKLESoil(on: root)
        addKLECloth(on: root)
        addKLEBase(on: root)
        addKLEShadow(on: root)
        polishSoftLipSprayMossCrestMaterials(on: root)
    }

    private static func addKLEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLEStems(on root: SCNNode) {
        if root.childNode(withName: "htKLEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLEBees(on root: SCNNode) {
        if root.childNode(withName: "htKLEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLEDew(on root: SCNNode) {
        if root.childNode(withName: "htKLEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLEStone(on root: SCNNode) {
        if root.childNode(withName: "htKLEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLESoil(on root: SCNNode) {
        if root.childNode(withName: "htKLESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLECloth(on root: SCNNode) {
        if root.childNode(withName: "htKLECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLEBase(on root: SCNNode) {
        if root.childNode(withName: "htKLEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
