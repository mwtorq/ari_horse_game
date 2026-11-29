import SceneKit
import UIKit

/// Soft HT SoftAmethystDeceiversCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmethystDeceiversCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMccBlooms(on: root)
        addMccStems(on: root)
        addMccLeaves(on: root)
        addMccBees(on: root)
        addMccDew(on: root)
        addMccGrass(on: root)
        addMccButterfly(on: root)
        addMccStone(on: root)
        addMccSoil(on: root)
        addMccCloth(on: root)
        addMccBase(on: root)
        addMccShadow(on: root)
        polishSoftAmethystDeceiversCrestMaterials(on: root)
    }

    private static func addMccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmethystDeceiversCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMccStems(on root: SCNNode) {
        if root.childNode(withName: "htMccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmethystDeceiversCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmethystDeceiversCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMccBees(on root: SCNNode) {
        if root.childNode(withName: "htMccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmethystDeceiversCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMccDew(on root: SCNNode) {
        if root.childNode(withName: "htMccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmethystDeceiversCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMccGrass(on root: SCNNode) {
        if root.childNode(withName: "htMccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmethystDeceiversCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmethystDeceiversCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMccStone(on root: SCNNode) {
        if root.childNode(withName: "htMccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmethystDeceiversCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMccSoil(on root: SCNNode) {
        if root.childNode(withName: "htMccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAmethystDeceiversCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMccCloth(on root: SCNNode) {
        if root.childNode(withName: "htMccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAmethystDeceiversCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMccBase(on root: SCNNode) {
        if root.childNode(withName: "htMccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAmethystDeceiversCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMccShadow(on root: SCNNode) {
        if root.childNode(withName: "htMccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMccShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAmethystDeceiversCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmethystDeceiversCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
