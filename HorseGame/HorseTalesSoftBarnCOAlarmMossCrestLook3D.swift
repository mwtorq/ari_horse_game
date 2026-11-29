import SceneKit
import UIKit

/// Soft HT SoftBarnCOAlarmMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnCOAlarmMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPMBlooms(on: root)
        addGPMStems(on: root)
        addGPMLeaves(on: root)
        addGPMBees(on: root)
        addGPMDew(on: root)
        addGPMGrass(on: root)
        addGPMButterfly(on: root)
        addGPMStone(on: root)
        addGPMSoil(on: root)
        addGPMCloth(on: root)
        addGPMBase(on: root)
        addGPMShadow(on: root)
        polishSoftBarnCOAlarmMossCrestMaterials(on: root)
    }

    private static func addGPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnCOAlarmMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPMStems(on root: SCNNode) {
        if root.childNode(withName: "htGPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnCOAlarmMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnCOAlarmMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPMBees(on root: SCNNode) {
        if root.childNode(withName: "htGPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnCOAlarmMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPMDew(on root: SCNNode) {
        if root.childNode(withName: "htGPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnCOAlarmMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnCOAlarmMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnCOAlarmMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPMStone(on root: SCNNode) {
        if root.childNode(withName: "htGPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnCOAlarmMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnCOAlarmMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnCOAlarmMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPMBase(on root: SCNNode) {
        if root.childNode(withName: "htGPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnCOAlarmMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnCOAlarmMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnCOAlarmMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
