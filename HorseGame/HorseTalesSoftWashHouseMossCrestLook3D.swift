import SceneKit
import UIKit

/// Soft HT SoftWashHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARMBlooms(on: root)
        addARMStems(on: root)
        addARMLeaves(on: root)
        addARMBees(on: root)
        addARMDew(on: root)
        addARMGrass(on: root)
        addARMButterfly(on: root)
        addARMStone(on: root)
        addARMSoil(on: root)
        addARMCloth(on: root)
        addARMBase(on: root)
        addARMShadow(on: root)
        polishSoftWashHouseMossCrestMaterials(on: root)
    }

    private static func addARMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARMStems(on root: SCNNode) {
        if root.childNode(withName: "htARMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARMBees(on root: SCNNode) {
        if root.childNode(withName: "htARMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARMDew(on root: SCNNode) {
        if root.childNode(withName: "htARMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARMGrass(on root: SCNNode) {
        if root.childNode(withName: "htARMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARMStone(on root: SCNNode) {
        if root.childNode(withName: "htARMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARMSoil(on root: SCNNode) {
        if root.childNode(withName: "htARMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARMCloth(on root: SCNNode) {
        if root.childNode(withName: "htARMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARMBase(on root: SCNNode) {
        if root.childNode(withName: "htARMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARMShadow(on root: SCNNode) {
        if root.childNode(withName: "htARMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
