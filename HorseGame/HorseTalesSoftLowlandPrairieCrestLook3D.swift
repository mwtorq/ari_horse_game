import SceneKit
import UIKit

/// Soft HT SoftLowlandPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLowlandPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLpxBlooms(on: root)
        addLpxStems(on: root)
        addLpxLeaves(on: root)
        addLpxBees(on: root)
        addLpxDew(on: root)
        addLpxGrass(on: root)
        addLpxButterfly(on: root)
        addLpxStone(on: root)
        addLpxSoil(on: root)
        addLpxCloth(on: root)
        addLpxBase(on: root)
        addLpxShadow(on: root)
        polishSoftLowlandPrairieCrestMaterials(on: root)
    }

    private static func addLpxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLpxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLowlandPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpxStems(on root: SCNNode) {
        if root.childNode(withName: "htLpxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLowlandPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLpxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLowlandPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLpxBees(on root: SCNNode) {
        if root.childNode(withName: "htLpxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLowlandPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpxDew(on root: SCNNode) {
        if root.childNode(withName: "htLpxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLowlandPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLpxGrass(on root: SCNNode) {
        if root.childNode(withName: "htLpxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLowlandPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLpxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLpxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLowlandPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpxStone(on root: SCNNode) {
        if root.childNode(withName: "htLpxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLowlandPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpxSoil(on root: SCNNode) {
        if root.childNode(withName: "htLpxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLowlandPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpxCloth(on root: SCNNode) {
        if root.childNode(withName: "htLpxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLowlandPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpxBase(on root: SCNNode) {
        if root.childNode(withName: "htLpxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLowlandPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpxShadow(on root: SCNNode) {
        if root.childNode(withName: "htLpxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLowlandPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLowlandPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
