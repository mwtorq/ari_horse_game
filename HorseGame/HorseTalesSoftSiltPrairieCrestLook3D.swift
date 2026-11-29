import SceneKit
import UIKit

/// Soft HT SoftSiltPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSiltPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStpBlooms(on: root)
        addStpStems(on: root)
        addStpLeaves(on: root)
        addStpBees(on: root)
        addStpDew(on: root)
        addStpGrass(on: root)
        addStpButterfly(on: root)
        addStpStone(on: root)
        addStpSoil(on: root)
        addStpCloth(on: root)
        addStpBase(on: root)
        addStpShadow(on: root)
        polishSoftSiltPrairieCrestMaterials(on: root)
    }

    private static func addStpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSiltPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStpStems(on root: SCNNode) {
        if root.childNode(withName: "htStpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSiltPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSiltPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStpBees(on root: SCNNode) {
        if root.childNode(withName: "htStpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSiltPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStpDew(on root: SCNNode) {
        if root.childNode(withName: "htStpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSiltPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStpGrass(on root: SCNNode) {
        if root.childNode(withName: "htStpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSiltPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSiltPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStpStone(on root: SCNNode) {
        if root.childNode(withName: "htStpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSiltPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStpSoil(on root: SCNNode) {
        if root.childNode(withName: "htStpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSiltPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStpCloth(on root: SCNNode) {
        if root.childNode(withName: "htStpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSiltPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStpBase(on root: SCNNode) {
        if root.childNode(withName: "htStpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSiltPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStpShadow(on root: SCNNode) {
        if root.childNode(withName: "htStpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStpShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSiltPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSiltPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
