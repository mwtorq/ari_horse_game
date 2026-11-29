import SceneKit
import UIKit

/// Soft HT SoftBatteryTesterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatteryTesterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDHBlooms(on: root)
        addEDHStems(on: root)
        addEDHLeaves(on: root)
        addEDHBees(on: root)
        addEDHDew(on: root)
        addEDHGrass(on: root)
        addEDHButterfly(on: root)
        addEDHStone(on: root)
        addEDHSoil(on: root)
        addEDHCloth(on: root)
        addEDHBase(on: root)
        addEDHShadow(on: root)
        polishSoftBatteryTesterMossCrestMaterials(on: root)
    }

    private static func addEDHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatteryTesterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDHStems(on root: SCNNode) {
        if root.childNode(withName: "htEDHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatteryTesterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatteryTesterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDHBees(on root: SCNNode) {
        if root.childNode(withName: "htEDHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatteryTesterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDHDew(on root: SCNNode) {
        if root.childNode(withName: "htEDHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatteryTesterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatteryTesterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatteryTesterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDHStone(on root: SCNNode) {
        if root.childNode(withName: "htEDHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatteryTesterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatteryTesterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatteryTesterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDHBase(on root: SCNNode) {
        if root.childNode(withName: "htEDHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatteryTesterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatteryTesterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatteryTesterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
