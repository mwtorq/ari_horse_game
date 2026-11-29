import SceneKit
import UIKit

/// Soft HT SoftSaffronCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaffronCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSahBlooms(on: root)
        addSahStems(on: root)
        addSahLeaves(on: root)
        addSahBees(on: root)
        addSahDew(on: root)
        addSahGrass(on: root)
        addSahButterfly(on: root)
        addSahStone(on: root)
        addSahSoil(on: root)
        addSahCloth(on: root)
        addSahBase(on: root)
        addSahShadow(on: root)
        polishSoftSaffronCrestMaterials(on: root)
    }

    private static func addSahBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSahBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaffronCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSahStems(on root: SCNNode) {
        if root.childNode(withName: "htSahStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaffronCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSahLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSahLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaffronCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSahBees(on root: SCNNode) {
        if root.childNode(withName: "htSahBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaffronCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSahDew(on root: SCNNode) {
        if root.childNode(withName: "htSahDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaffronCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSahGrass(on root: SCNNode) {
        if root.childNode(withName: "htSahGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaffronCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSahButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSahButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaffronCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSahStone(on root: SCNNode) {
        if root.childNode(withName: "htSahStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaffronCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSahSoil(on root: SCNNode) {
        if root.childNode(withName: "htSahSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaffronCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSahCloth(on root: SCNNode) {
        if root.childNode(withName: "htSahCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaffronCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSahBase(on root: SCNNode) {
        if root.childNode(withName: "htSahBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaffronCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSahShadow(on root: SCNNode) {
        if root.childNode(withName: "htSahShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSahShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaffronCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaffronCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
