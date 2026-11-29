import SceneKit
import UIKit

/// Soft HT SoftBobbinWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEEBlooms(on: root)
        addKEEStems(on: root)
        addKEELeaves(on: root)
        addKEEBees(on: root)
        addKEEDew(on: root)
        addKEEGrass(on: root)
        addKEEButterfly(on: root)
        addKEEStone(on: root)
        addKEESoil(on: root)
        addKEECloth(on: root)
        addKEEBase(on: root)
        addKEEShadow(on: root)
        polishSoftBobbinWashBarnMossCrestMaterials(on: root)
    }

    private static func addKEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEEStems(on root: SCNNode) {
        if root.childNode(withName: "htKEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEEBees(on root: SCNNode) {
        if root.childNode(withName: "htKEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEEDew(on root: SCNNode) {
        if root.childNode(withName: "htKEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEEStone(on root: SCNNode) {
        if root.childNode(withName: "htKEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEESoil(on root: SCNNode) {
        if root.childNode(withName: "htKEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEECloth(on root: SCNNode) {
        if root.childNode(withName: "htKEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEEBase(on root: SCNNode) {
        if root.childNode(withName: "htKEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBobbinWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
