import SceneKit
import UIKit

/// Soft HT SoftOutwashPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOutwashPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOwsBlooms(on: root)
        addOwsStems(on: root)
        addOwsLeaves(on: root)
        addOwsBees(on: root)
        addOwsDew(on: root)
        addOwsGrass(on: root)
        addOwsButterfly(on: root)
        addOwsStone(on: root)
        addOwsSoil(on: root)
        addOwsCloth(on: root)
        addOwsBase(on: root)
        addOwsShadow(on: root)
        polishSoftOutwashPrairieCrestMaterials(on: root)
    }

    private static func addOwsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOwsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOutwashPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwsStems(on root: SCNNode) {
        if root.childNode(withName: "htOwsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOutwashPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOwsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOwsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOutwashPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOwsBees(on root: SCNNode) {
        if root.childNode(withName: "htOwsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOutwashPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwsDew(on root: SCNNode) {
        if root.childNode(withName: "htOwsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOutwashPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOwsGrass(on root: SCNNode) {
        if root.childNode(withName: "htOwsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOutwashPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOwsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOwsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOutwashPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwsStone(on root: SCNNode) {
        if root.childNode(withName: "htOwsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOutwashPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOwsSoil(on root: SCNNode) {
        if root.childNode(withName: "htOwsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOutwashPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwsCloth(on root: SCNNode) {
        if root.childNode(withName: "htOwsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOutwashPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwsBase(on root: SCNNode) {
        if root.childNode(withName: "htOwsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOutwashPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwsShadow(on root: SCNNode) {
        if root.childNode(withName: "htOwsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOutwashPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOutwashPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
