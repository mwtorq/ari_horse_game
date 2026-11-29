import SceneKit
import UIKit

/// Soft HT SoftMarkingGaugeMetalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarkingGaugeMetalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFEBlooms(on: root)
        addEFEStems(on: root)
        addEFELeaves(on: root)
        addEFEBees(on: root)
        addEFEDew(on: root)
        addEFEGrass(on: root)
        addEFEButterfly(on: root)
        addEFEStone(on: root)
        addEFESoil(on: root)
        addEFECloth(on: root)
        addEFEBase(on: root)
        addEFEShadow(on: root)
        polishSoftMarkingGaugeMetalMossCrestMaterials(on: root)
    }

    private static func addEFEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarkingGaugeMetalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFEStems(on root: SCNNode) {
        if root.childNode(withName: "htEFEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarkingGaugeMetalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarkingGaugeMetalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFEBees(on root: SCNNode) {
        if root.childNode(withName: "htEFEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarkingGaugeMetalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFEDew(on root: SCNNode) {
        if root.childNode(withName: "htEFEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarkingGaugeMetalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarkingGaugeMetalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarkingGaugeMetalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFEStone(on root: SCNNode) {
        if root.childNode(withName: "htEFEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarkingGaugeMetalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFESoil(on root: SCNNode) {
        if root.childNode(withName: "htEFESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMarkingGaugeMetalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFECloth(on root: SCNNode) {
        if root.childNode(withName: "htEFECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMarkingGaugeMetalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFEBase(on root: SCNNode) {
        if root.childNode(withName: "htEFEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMarkingGaugeMetalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMarkingGaugeMetalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarkingGaugeMetalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
