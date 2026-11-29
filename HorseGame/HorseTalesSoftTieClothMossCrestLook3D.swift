import SceneKit
import UIKit

/// Soft HT SoftTieClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILMBlooms(on: root)
        addILMStems(on: root)
        addILMLeaves(on: root)
        addILMBees(on: root)
        addILMDew(on: root)
        addILMGrass(on: root)
        addILMButterfly(on: root)
        addILMStone(on: root)
        addILMSoil(on: root)
        addILMCloth(on: root)
        addILMBase(on: root)
        addILMShadow(on: root)
        polishSoftTieClothMossCrestMaterials(on: root)
    }

    private static func addILMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILMStems(on root: SCNNode) {
        if root.childNode(withName: "htILMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILMBees(on root: SCNNode) {
        if root.childNode(withName: "htILMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILMDew(on root: SCNNode) {
        if root.childNode(withName: "htILMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILMGrass(on root: SCNNode) {
        if root.childNode(withName: "htILMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILMStone(on root: SCNNode) {
        if root.childNode(withName: "htILMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILMSoil(on root: SCNNode) {
        if root.childNode(withName: "htILMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILMCloth(on root: SCNNode) {
        if root.childNode(withName: "htILMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILMBase(on root: SCNNode) {
        if root.childNode(withName: "htILMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILMShadow(on root: SCNNode) {
        if root.childNode(withName: "htILMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
