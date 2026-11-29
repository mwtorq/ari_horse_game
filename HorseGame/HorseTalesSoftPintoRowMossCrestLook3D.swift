import SceneKit
import UIKit

/// Soft HT SoftPintoRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPintoRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADMBlooms(on: root)
        addADMStems(on: root)
        addADMLeaves(on: root)
        addADMBees(on: root)
        addADMDew(on: root)
        addADMGrass(on: root)
        addADMButterfly(on: root)
        addADMStone(on: root)
        addADMSoil(on: root)
        addADMCloth(on: root)
        addADMBase(on: root)
        addADMShadow(on: root)
        polishSoftPintoRowMossCrestMaterials(on: root)
    }

    private static func addADMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPintoRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADMStems(on root: SCNNode) {
        if root.childNode(withName: "htADMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPintoRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPintoRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADMBees(on root: SCNNode) {
        if root.childNode(withName: "htADMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPintoRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADMDew(on root: SCNNode) {
        if root.childNode(withName: "htADMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPintoRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADMGrass(on root: SCNNode) {
        if root.childNode(withName: "htADMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPintoRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPintoRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADMStone(on root: SCNNode) {
        if root.childNode(withName: "htADMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPintoRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADMSoil(on root: SCNNode) {
        if root.childNode(withName: "htADMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADMCloth(on root: SCNNode) {
        if root.childNode(withName: "htADMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADMBase(on root: SCNNode) {
        if root.childNode(withName: "htADMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADMShadow(on root: SCNNode) {
        if root.childNode(withName: "htADMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPintoRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
