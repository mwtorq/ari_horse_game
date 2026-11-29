import SceneKit
import UIKit

/// Soft HT SoftSlapFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlapFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETUBlooms(on: root)
        addETUStems(on: root)
        addETULeaves(on: root)
        addETUBees(on: root)
        addETUDew(on: root)
        addETUGrass(on: root)
        addETUButterfly(on: root)
        addETUStone(on: root)
        addETUSoil(on: root)
        addETUCloth(on: root)
        addETUBase(on: root)
        addETUShadow(on: root)
        polishSoftSlapFileMossCrestMaterials(on: root)
    }

    private static func addETUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlapFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETUStems(on root: SCNNode) {
        if root.childNode(withName: "htETUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlapFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETULeaves(on root: SCNNode) {
        if root.childNode(withName: "htETULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlapFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETUBees(on root: SCNNode) {
        if root.childNode(withName: "htETUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlapFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETUDew(on root: SCNNode) {
        if root.childNode(withName: "htETUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlapFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETUGrass(on root: SCNNode) {
        if root.childNode(withName: "htETUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlapFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlapFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETUStone(on root: SCNNode) {
        if root.childNode(withName: "htETUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlapFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETUSoil(on root: SCNNode) {
        if root.childNode(withName: "htETUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlapFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETUCloth(on root: SCNNode) {
        if root.childNode(withName: "htETUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlapFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETUBase(on root: SCNNode) {
        if root.childNode(withName: "htETUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlapFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETUShadow(on root: SCNNode) {
        if root.childNode(withName: "htETUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlapFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlapFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
