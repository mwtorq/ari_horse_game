import SceneKit
import UIKit

/// Soft HT SoftFlagBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWEBlooms(on: root)
        addIWEStems(on: root)
        addIWELeaves(on: root)
        addIWEBees(on: root)
        addIWEDew(on: root)
        addIWEGrass(on: root)
        addIWEButterfly(on: root)
        addIWEStone(on: root)
        addIWESoil(on: root)
        addIWECloth(on: root)
        addIWEBase(on: root)
        addIWEShadow(on: root)
        polishSoftFlagBlueBarnMossCrestMaterials(on: root)
    }

    private static func addIWEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWEStems(on root: SCNNode) {
        if root.childNode(withName: "htIWEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWEBees(on root: SCNNode) {
        if root.childNode(withName: "htIWEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWEDew(on root: SCNNode) {
        if root.childNode(withName: "htIWEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWEStone(on root: SCNNode) {
        if root.childNode(withName: "htIWEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWESoil(on root: SCNNode) {
        if root.childNode(withName: "htIWESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWECloth(on root: SCNNode) {
        if root.childNode(withName: "htIWECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWEBase(on root: SCNNode) {
        if root.childNode(withName: "htIWEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
