import SceneKit
import UIKit

/// Soft HT SoftSmokeAlarmBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmokeAlarmBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWNBlooms(on: root)
        addFWNStems(on: root)
        addFWNLeaves(on: root)
        addFWNBees(on: root)
        addFWNDew(on: root)
        addFWNGrass(on: root)
        addFWNButterfly(on: root)
        addFWNStone(on: root)
        addFWNSoil(on: root)
        addFWNCloth(on: root)
        addFWNBase(on: root)
        addFWNShadow(on: root)
        polishSoftSmokeAlarmBarnMossCrestMaterials(on: root)
    }

    private static func addFWNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmokeAlarmBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWNStems(on root: SCNNode) {
        if root.childNode(withName: "htFWNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmokeAlarmBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmokeAlarmBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWNBees(on root: SCNNode) {
        if root.childNode(withName: "htFWNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmokeAlarmBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWNDew(on root: SCNNode) {
        if root.childNode(withName: "htFWNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmokeAlarmBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmokeAlarmBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmokeAlarmBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWNStone(on root: SCNNode) {
        if root.childNode(withName: "htFWNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmokeAlarmBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSmokeAlarmBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSmokeAlarmBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWNBase(on root: SCNNode) {
        if root.childNode(withName: "htFWNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSmokeAlarmBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSmokeAlarmBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmokeAlarmBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
