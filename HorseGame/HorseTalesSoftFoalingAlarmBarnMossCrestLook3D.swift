import SceneKit
import UIKit

/// Soft HT SoftFoalingAlarmBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalingAlarmBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCIBlooms(on: root)
        addGCIStems(on: root)
        addGCILeaves(on: root)
        addGCIBees(on: root)
        addGCIDew(on: root)
        addGCIGrass(on: root)
        addGCIButterfly(on: root)
        addGCIStone(on: root)
        addGCISoil(on: root)
        addGCICloth(on: root)
        addGCIBase(on: root)
        addGCIShadow(on: root)
        polishSoftFoalingAlarmBarnMossCrestMaterials(on: root)
    }

    private static func addGCIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalingAlarmBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCIStems(on root: SCNNode) {
        if root.childNode(withName: "htGCIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalingAlarmBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalingAlarmBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCIBees(on root: SCNNode) {
        if root.childNode(withName: "htGCIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalingAlarmBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCIDew(on root: SCNNode) {
        if root.childNode(withName: "htGCIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalingAlarmBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalingAlarmBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalingAlarmBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCIStone(on root: SCNNode) {
        if root.childNode(withName: "htGCIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalingAlarmBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCISoil(on root: SCNNode) {
        if root.childNode(withName: "htGCISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoalingAlarmBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCICloth(on root: SCNNode) {
        if root.childNode(withName: "htGCICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoalingAlarmBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCIBase(on root: SCNNode) {
        if root.childNode(withName: "htGCIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoalingAlarmBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoalingAlarmBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalingAlarmBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
