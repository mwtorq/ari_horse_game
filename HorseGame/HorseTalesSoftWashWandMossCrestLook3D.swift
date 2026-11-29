import SceneKit
import UIKit

/// Soft HT SoftWashWandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashWandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVMBlooms(on: root)
        addAVMStems(on: root)
        addAVMLeaves(on: root)
        addAVMBees(on: root)
        addAVMDew(on: root)
        addAVMGrass(on: root)
        addAVMButterfly(on: root)
        addAVMStone(on: root)
        addAVMSoil(on: root)
        addAVMCloth(on: root)
        addAVMBase(on: root)
        addAVMShadow(on: root)
        polishSoftWashWandMossCrestMaterials(on: root)
    }

    private static func addAVMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashWandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVMStems(on root: SCNNode) {
        if root.childNode(withName: "htAVMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashWandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashWandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVMBees(on root: SCNNode) {
        if root.childNode(withName: "htAVMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashWandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVMDew(on root: SCNNode) {
        if root.childNode(withName: "htAVMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashWandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashWandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashWandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVMStone(on root: SCNNode) {
        if root.childNode(withName: "htAVMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashWandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashWandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashWandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVMBase(on root: SCNNode) {
        if root.childNode(withName: "htAVMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashWandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashWandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashWandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
