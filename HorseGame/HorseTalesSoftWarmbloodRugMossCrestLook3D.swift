import SceneKit
import UIKit

/// Soft HT SoftWarmbloodRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWarmbloodRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZUBlooms(on: root)
        addFZUStems(on: root)
        addFZULeaves(on: root)
        addFZUBees(on: root)
        addFZUDew(on: root)
        addFZUGrass(on: root)
        addFZUButterfly(on: root)
        addFZUStone(on: root)
        addFZUSoil(on: root)
        addFZUCloth(on: root)
        addFZUBase(on: root)
        addFZUShadow(on: root)
        polishSoftWarmbloodRugMossCrestMaterials(on: root)
    }

    private static func addFZUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWarmbloodRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZUStems(on root: SCNNode) {
        if root.childNode(withName: "htFZUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWarmbloodRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWarmbloodRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZUBees(on root: SCNNode) {
        if root.childNode(withName: "htFZUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWarmbloodRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZUDew(on root: SCNNode) {
        if root.childNode(withName: "htFZUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWarmbloodRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWarmbloodRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWarmbloodRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZUStone(on root: SCNNode) {
        if root.childNode(withName: "htFZUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWarmbloodRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmbloodRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmbloodRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZUBase(on root: SCNNode) {
        if root.childNode(withName: "htFZUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmbloodRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmbloodRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWarmbloodRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
