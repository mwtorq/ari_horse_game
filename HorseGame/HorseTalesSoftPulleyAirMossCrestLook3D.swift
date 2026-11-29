import SceneKit
import UIKit

/// Soft HT SoftPulleyAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPulleyAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMEBlooms(on: root)
        addEMEStems(on: root)
        addEMELeaves(on: root)
        addEMEBees(on: root)
        addEMEDew(on: root)
        addEMEGrass(on: root)
        addEMEButterfly(on: root)
        addEMEStone(on: root)
        addEMESoil(on: root)
        addEMECloth(on: root)
        addEMEBase(on: root)
        addEMEShadow(on: root)
        polishSoftPulleyAirMossCrestMaterials(on: root)
    }

    private static func addEMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPulleyAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMEStems(on root: SCNNode) {
        if root.childNode(withName: "htEMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPulleyAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPulleyAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMEBees(on root: SCNNode) {
        if root.childNode(withName: "htEMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPulleyAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMEDew(on root: SCNNode) {
        if root.childNode(withName: "htEMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPulleyAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPulleyAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPulleyAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMEStone(on root: SCNNode) {
        if root.childNode(withName: "htEMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPulleyAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMESoil(on root: SCNNode) {
        if root.childNode(withName: "htEMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPulleyAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMECloth(on root: SCNNode) {
        if root.childNode(withName: "htEMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPulleyAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMEBase(on root: SCNNode) {
        if root.childNode(withName: "htEMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPulleyAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPulleyAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPulleyAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
