import SceneKit
import UIKit

/// Soft HT SoftLidWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAMBlooms(on: root)
        addKAMStems(on: root)
        addKAMLeaves(on: root)
        addKAMBees(on: root)
        addKAMDew(on: root)
        addKAMGrass(on: root)
        addKAMButterfly(on: root)
        addKAMStone(on: root)
        addKAMSoil(on: root)
        addKAMCloth(on: root)
        addKAMBase(on: root)
        addKAMShadow(on: root)
        polishSoftLidWashBarnMossCrestMaterials(on: root)
    }

    private static func addKAMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAMStems(on root: SCNNode) {
        if root.childNode(withName: "htKAMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAMBees(on root: SCNNode) {
        if root.childNode(withName: "htKAMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAMDew(on root: SCNNode) {
        if root.childNode(withName: "htKAMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAMStone(on root: SCNNode) {
        if root.childNode(withName: "htKAMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAMBase(on root: SCNNode) {
        if root.childNode(withName: "htKAMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
