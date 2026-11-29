import SceneKit
import UIKit

/// Soft HT SoftWeederToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeederToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMEBlooms(on: root)
        addDMEStems(on: root)
        addDMELeaves(on: root)
        addDMEBees(on: root)
        addDMEDew(on: root)
        addDMEGrass(on: root)
        addDMEButterfly(on: root)
        addDMEStone(on: root)
        addDMESoil(on: root)
        addDMECloth(on: root)
        addDMEBase(on: root)
        addDMEShadow(on: root)
        polishSoftWeederToolMossCrestMaterials(on: root)
    }

    private static func addDMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeederToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMEStems(on root: SCNNode) {
        if root.childNode(withName: "htDMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeederToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeederToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMEBees(on root: SCNNode) {
        if root.childNode(withName: "htDMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeederToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMEDew(on root: SCNNode) {
        if root.childNode(withName: "htDMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeederToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeederToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeederToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMEStone(on root: SCNNode) {
        if root.childNode(withName: "htDMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeederToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMESoil(on root: SCNNode) {
        if root.childNode(withName: "htDMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeederToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMECloth(on root: SCNNode) {
        if root.childNode(withName: "htDMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeederToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMEBase(on root: SCNNode) {
        if root.childNode(withName: "htDMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeederToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeederToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeederToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
