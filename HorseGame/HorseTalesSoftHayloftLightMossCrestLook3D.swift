import SceneKit
import UIKit

/// Soft HT SoftHayloftLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTEBlooms(on: root)
        addGTEStems(on: root)
        addGTELeaves(on: root)
        addGTEBees(on: root)
        addGTEDew(on: root)
        addGTEGrass(on: root)
        addGTEButterfly(on: root)
        addGTEStone(on: root)
        addGTESoil(on: root)
        addGTECloth(on: root)
        addGTEBase(on: root)
        addGTEShadow(on: root)
        polishSoftHayloftLightMossCrestMaterials(on: root)
    }

    private static func addGTEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTEStems(on root: SCNNode) {
        if root.childNode(withName: "htGTEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTEBees(on root: SCNNode) {
        if root.childNode(withName: "htGTEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTEDew(on root: SCNNode) {
        if root.childNode(withName: "htGTEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTEStone(on root: SCNNode) {
        if root.childNode(withName: "htGTEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTESoil(on root: SCNNode) {
        if root.childNode(withName: "htGTESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTECloth(on root: SCNNode) {
        if root.childNode(withName: "htGTECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTEBase(on root: SCNNode) {
        if root.childNode(withName: "htGTEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
