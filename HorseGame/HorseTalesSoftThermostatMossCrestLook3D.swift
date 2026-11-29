import SceneKit
import UIKit

/// Soft HT SoftThermostatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThermostatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRMBlooms(on: root)
        addCRMStems(on: root)
        addCRMLeaves(on: root)
        addCRMBees(on: root)
        addCRMDew(on: root)
        addCRMGrass(on: root)
        addCRMButterfly(on: root)
        addCRMStone(on: root)
        addCRMSoil(on: root)
        addCRMCloth(on: root)
        addCRMBase(on: root)
        addCRMShadow(on: root)
        polishSoftThermostatMossCrestMaterials(on: root)
    }

    private static func addCRMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThermostatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRMStems(on root: SCNNode) {
        if root.childNode(withName: "htCRMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThermostatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThermostatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRMBees(on root: SCNNode) {
        if root.childNode(withName: "htCRMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThermostatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRMDew(on root: SCNNode) {
        if root.childNode(withName: "htCRMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThermostatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThermostatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThermostatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRMStone(on root: SCNNode) {
        if root.childNode(withName: "htCRMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThermostatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThermostatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThermostatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRMBase(on root: SCNNode) {
        if root.childNode(withName: "htCRMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThermostatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThermostatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThermostatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
