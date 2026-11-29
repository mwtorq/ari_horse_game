import SceneKit
import UIKit

/// Soft HT SoftStableThermoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableThermoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSMBlooms(on: root)
        addGSMStems(on: root)
        addGSMLeaves(on: root)
        addGSMBees(on: root)
        addGSMDew(on: root)
        addGSMGrass(on: root)
        addGSMButterfly(on: root)
        addGSMStone(on: root)
        addGSMSoil(on: root)
        addGSMCloth(on: root)
        addGSMBase(on: root)
        addGSMShadow(on: root)
        polishSoftStableThermoMossCrestMaterials(on: root)
    }

    private static func addGSMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableThermoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSMStems(on root: SCNNode) {
        if root.childNode(withName: "htGSMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableThermoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableThermoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSMBees(on root: SCNNode) {
        if root.childNode(withName: "htGSMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableThermoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSMDew(on root: SCNNode) {
        if root.childNode(withName: "htGSMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableThermoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableThermoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableThermoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSMStone(on root: SCNNode) {
        if root.childNode(withName: "htGSMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableThermoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableThermoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableThermoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSMBase(on root: SCNNode) {
        if root.childNode(withName: "htGSMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableThermoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableThermoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableThermoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
