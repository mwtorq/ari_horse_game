import SceneKit
import UIKit

/// Soft HT SoftStableOfficeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableOfficeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRMBlooms(on: root)
        addGRMStems(on: root)
        addGRMLeaves(on: root)
        addGRMBees(on: root)
        addGRMDew(on: root)
        addGRMGrass(on: root)
        addGRMButterfly(on: root)
        addGRMStone(on: root)
        addGRMSoil(on: root)
        addGRMCloth(on: root)
        addGRMBase(on: root)
        addGRMShadow(on: root)
        polishSoftStableOfficeMossCrestMaterials(on: root)
    }

    private static func addGRMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableOfficeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRMStems(on root: SCNNode) {
        if root.childNode(withName: "htGRMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableOfficeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableOfficeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRMBees(on root: SCNNode) {
        if root.childNode(withName: "htGRMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableOfficeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRMDew(on root: SCNNode) {
        if root.childNode(withName: "htGRMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableOfficeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableOfficeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableOfficeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRMStone(on root: SCNNode) {
        if root.childNode(withName: "htGRMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableOfficeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableOfficeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableOfficeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRMBase(on root: SCNNode) {
        if root.childNode(withName: "htGRMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableOfficeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableOfficeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableOfficeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
