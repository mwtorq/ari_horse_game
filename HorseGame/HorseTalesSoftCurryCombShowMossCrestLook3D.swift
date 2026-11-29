import SceneKit
import UIKit

/// Soft HT SoftCurryCombShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurryCombShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAIBlooms(on: root)
        addGAIStems(on: root)
        addGAILeaves(on: root)
        addGAIBees(on: root)
        addGAIDew(on: root)
        addGAIGrass(on: root)
        addGAIButterfly(on: root)
        addGAIStone(on: root)
        addGAISoil(on: root)
        addGAICloth(on: root)
        addGAIBase(on: root)
        addGAIShadow(on: root)
        polishSoftCurryCombShowMossCrestMaterials(on: root)
    }

    private static func addGAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurryCombShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAIStems(on root: SCNNode) {
        if root.childNode(withName: "htGAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurryCombShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurryCombShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAIBees(on root: SCNNode) {
        if root.childNode(withName: "htGAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurryCombShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAIDew(on root: SCNNode) {
        if root.childNode(withName: "htGAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurryCombShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurryCombShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurryCombShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAIStone(on root: SCNNode) {
        if root.childNode(withName: "htGAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurryCombShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAISoil(on root: SCNNode) {
        if root.childNode(withName: "htGAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurryCombShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAICloth(on root: SCNNode) {
        if root.childNode(withName: "htGAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurryCombShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAIBase(on root: SCNNode) {
        if root.childNode(withName: "htGAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurryCombShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurryCombShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurryCombShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
