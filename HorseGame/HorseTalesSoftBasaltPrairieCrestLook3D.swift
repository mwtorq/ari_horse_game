import SceneKit
import UIKit

/// Soft HT SoftBasaltPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasaltPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBsuBlooms(on: root)
        addBsuStems(on: root)
        addBsuLeaves(on: root)
        addBsuBees(on: root)
        addBsuDew(on: root)
        addBsuGrass(on: root)
        addBsuButterfly(on: root)
        addBsuStone(on: root)
        addBsuSoil(on: root)
        addBsuCloth(on: root)
        addBsuBase(on: root)
        addBsuShadow(on: root)
        polishSoftBasaltPrairieCrestMaterials(on: root)
    }

    private static func addBsuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBsuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasaltPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsuStems(on root: SCNNode) {
        if root.childNode(withName: "htBsuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasaltPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBsuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasaltPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBsuBees(on root: SCNNode) {
        if root.childNode(withName: "htBsuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasaltPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsuDew(on root: SCNNode) {
        if root.childNode(withName: "htBsuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasaltPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBsuGrass(on root: SCNNode) {
        if root.childNode(withName: "htBsuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasaltPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBsuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBsuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasaltPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsuStone(on root: SCNNode) {
        if root.childNode(withName: "htBsuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasaltPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsuSoil(on root: SCNNode) {
        if root.childNode(withName: "htBsuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBasaltPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsuCloth(on root: SCNNode) {
        if root.childNode(withName: "htBsuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBasaltPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsuBase(on root: SCNNode) {
        if root.childNode(withName: "htBsuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBasaltPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsuShadow(on root: SCNNode) {
        if root.childNode(withName: "htBsuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBasaltPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasaltPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
