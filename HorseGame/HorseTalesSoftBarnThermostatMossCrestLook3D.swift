import SceneKit
import UIKit

/// Soft HT SoftBarnThermostatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnThermostatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQBBlooms(on: root)
        addGQBStems(on: root)
        addGQBLeaves(on: root)
        addGQBBees(on: root)
        addGQBDew(on: root)
        addGQBGrass(on: root)
        addGQBButterfly(on: root)
        addGQBStone(on: root)
        addGQBSoil(on: root)
        addGQBCloth(on: root)
        addGQBBase(on: root)
        addGQBShadow(on: root)
        polishSoftBarnThermostatMossCrestMaterials(on: root)
    }

    private static func addGQBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnThermostatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQBStems(on root: SCNNode) {
        if root.childNode(withName: "htGQBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnThermostatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnThermostatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQBBees(on root: SCNNode) {
        if root.childNode(withName: "htGQBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnThermostatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQBDew(on root: SCNNode) {
        if root.childNode(withName: "htGQBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnThermostatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnThermostatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnThermostatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQBStone(on root: SCNNode) {
        if root.childNode(withName: "htGQBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnThermostatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnThermostatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnThermostatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQBBase(on root: SCNNode) {
        if root.childNode(withName: "htGQBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnThermostatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnThermostatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnThermostatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
