import SceneKit
import UIKit

/// Soft HT SoftStallKitLimeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitLimeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJEBlooms(on: root)
        addHJEStems(on: root)
        addHJELeaves(on: root)
        addHJEBees(on: root)
        addHJEDew(on: root)
        addHJEGrass(on: root)
        addHJEButterfly(on: root)
        addHJEStone(on: root)
        addHJESoil(on: root)
        addHJECloth(on: root)
        addHJEBase(on: root)
        addHJEShadow(on: root)
        polishSoftStallKitLimeMossCrestMaterials(on: root)
    }

    private static func addHJEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitLimeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJEStems(on root: SCNNode) {
        if root.childNode(withName: "htHJEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitLimeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitLimeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJEBees(on root: SCNNode) {
        if root.childNode(withName: "htHJEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitLimeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJEDew(on root: SCNNode) {
        if root.childNode(withName: "htHJEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitLimeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitLimeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitLimeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJEStone(on root: SCNNode) {
        if root.childNode(withName: "htHJEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitLimeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJESoil(on root: SCNNode) {
        if root.childNode(withName: "htHJESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitLimeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJECloth(on root: SCNNode) {
        if root.childNode(withName: "htHJECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitLimeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJEBase(on root: SCNNode) {
        if root.childNode(withName: "htHJEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitLimeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitLimeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitLimeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
