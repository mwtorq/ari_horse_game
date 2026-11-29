import SceneKit
import UIKit

/// Soft HT SoftXRayMachineBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXRayMachineBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGMBlooms(on: root)
        addGGMStems(on: root)
        addGGMLeaves(on: root)
        addGGMBees(on: root)
        addGGMDew(on: root)
        addGGMGrass(on: root)
        addGGMButterfly(on: root)
        addGGMStone(on: root)
        addGGMSoil(on: root)
        addGGMCloth(on: root)
        addGGMBase(on: root)
        addGGMShadow(on: root)
        polishSoftXRayMachineBarnMossCrestMaterials(on: root)
    }

    private static func addGGMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softXRayMachineBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGMStems(on root: SCNNode) {
        if root.childNode(withName: "htGGMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softXRayMachineBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softXRayMachineBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGMBees(on root: SCNNode) {
        if root.childNode(withName: "htGGMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softXRayMachineBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGMDew(on root: SCNNode) {
        if root.childNode(withName: "htGGMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softXRayMachineBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softXRayMachineBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softXRayMachineBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGMStone(on root: SCNNode) {
        if root.childNode(withName: "htGGMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softXRayMachineBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXRayMachineBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXRayMachineBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGMBase(on root: SCNNode) {
        if root.childNode(withName: "htGGMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXRayMachineBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXRayMachineBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXRayMachineBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
