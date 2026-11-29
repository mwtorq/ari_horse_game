import SceneKit
import UIKit

/// Soft HT SoftAthalliaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAthalliaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKnxBlooms(on: root)
        addKnxStems(on: root)
        addKnxLeaves(on: root)
        addKnxBees(on: root)
        addKnxDew(on: root)
        addKnxGrass(on: root)
        addKnxButterfly(on: root)
        addKnxStone(on: root)
        addKnxSoil(on: root)
        addKnxCloth(on: root)
        addKnxBase(on: root)
        addKnxShadow(on: root)
        polishSoftAthalliaCrestMaterials(on: root)
    }

    private static func addKnxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKnxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAthalliaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnxStems(on root: SCNNode) {
        if root.childNode(withName: "htKnxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAthalliaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKnxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKnxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAthalliaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKnxBees(on root: SCNNode) {
        if root.childNode(withName: "htKnxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAthalliaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnxDew(on root: SCNNode) {
        if root.childNode(withName: "htKnxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAthalliaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKnxGrass(on root: SCNNode) {
        if root.childNode(withName: "htKnxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAthalliaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKnxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKnxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAthalliaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnxStone(on root: SCNNode) {
        if root.childNode(withName: "htKnxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAthalliaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKnxSoil(on root: SCNNode) {
        if root.childNode(withName: "htKnxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAthalliaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnxCloth(on root: SCNNode) {
        if root.childNode(withName: "htKnxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAthalliaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnxBase(on root: SCNNode) {
        if root.childNode(withName: "htKnxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAthalliaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnxShadow(on root: SCNNode) {
        if root.childNode(withName: "htKnxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAthalliaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAthalliaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
