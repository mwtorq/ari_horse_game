import SceneKit
import UIKit

/// Soft HT SoftManualDrainAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManualDrainAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMRBlooms(on: root)
        addEMRStems(on: root)
        addEMRLeaves(on: root)
        addEMRBees(on: root)
        addEMRDew(on: root)
        addEMRGrass(on: root)
        addEMRButterfly(on: root)
        addEMRStone(on: root)
        addEMRSoil(on: root)
        addEMRCloth(on: root)
        addEMRBase(on: root)
        addEMRShadow(on: root)
        polishSoftManualDrainAirMossCrestMaterials(on: root)
    }

    private static func addEMRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softManualDrainAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMRStems(on root: SCNNode) {
        if root.childNode(withName: "htEMRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softManualDrainAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softManualDrainAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMRBees(on root: SCNNode) {
        if root.childNode(withName: "htEMRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softManualDrainAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMRDew(on root: SCNNode) {
        if root.childNode(withName: "htEMRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softManualDrainAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softManualDrainAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softManualDrainAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMRStone(on root: SCNNode) {
        if root.childNode(withName: "htEMRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softManualDrainAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManualDrainAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManualDrainAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMRBase(on root: SCNNode) {
        if root.childNode(withName: "htEMRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManualDrainAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManualDrainAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManualDrainAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
