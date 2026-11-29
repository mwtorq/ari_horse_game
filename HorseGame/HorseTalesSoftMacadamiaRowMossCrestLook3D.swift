import SceneKit
import UIKit

/// Soft HT SoftMacadamiaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMacadamiaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALMBlooms(on: root)
        addALMStems(on: root)
        addALMLeaves(on: root)
        addALMBees(on: root)
        addALMDew(on: root)
        addALMGrass(on: root)
        addALMButterfly(on: root)
        addALMStone(on: root)
        addALMSoil(on: root)
        addALMCloth(on: root)
        addALMBase(on: root)
        addALMShadow(on: root)
        polishSoftMacadamiaRowMossCrestMaterials(on: root)
    }

    private static func addALMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMacadamiaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALMStems(on root: SCNNode) {
        if root.childNode(withName: "htALMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMacadamiaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMacadamiaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALMBees(on root: SCNNode) {
        if root.childNode(withName: "htALMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMacadamiaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALMDew(on root: SCNNode) {
        if root.childNode(withName: "htALMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMacadamiaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALMGrass(on root: SCNNode) {
        if root.childNode(withName: "htALMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMacadamiaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMacadamiaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALMStone(on root: SCNNode) {
        if root.childNode(withName: "htALMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMacadamiaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALMSoil(on root: SCNNode) {
        if root.childNode(withName: "htALMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMacadamiaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALMCloth(on root: SCNNode) {
        if root.childNode(withName: "htALMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMacadamiaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALMBase(on root: SCNNode) {
        if root.childNode(withName: "htALMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMacadamiaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALMShadow(on root: SCNNode) {
        if root.childNode(withName: "htALMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMacadamiaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMacadamiaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
