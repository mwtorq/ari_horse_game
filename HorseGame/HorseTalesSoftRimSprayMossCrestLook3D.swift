import SceneKit
import UIKit

/// Soft HT SoftRimSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHMBlooms(on: root)
        addKHMStems(on: root)
        addKHMLeaves(on: root)
        addKHMBees(on: root)
        addKHMDew(on: root)
        addKHMGrass(on: root)
        addKHMButterfly(on: root)
        addKHMStone(on: root)
        addKHMSoil(on: root)
        addKHMCloth(on: root)
        addKHMBase(on: root)
        addKHMShadow(on: root)
        polishSoftRimSprayMossCrestMaterials(on: root)
    }

    private static func addKHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHMStems(on root: SCNNode) {
        if root.childNode(withName: "htKHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHMBees(on root: SCNNode) {
        if root.childNode(withName: "htKHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHMDew(on root: SCNNode) {
        if root.childNode(withName: "htKHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHMStone(on root: SCNNode) {
        if root.childNode(withName: "htKHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHMBase(on root: SCNNode) {
        if root.childNode(withName: "htKHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
