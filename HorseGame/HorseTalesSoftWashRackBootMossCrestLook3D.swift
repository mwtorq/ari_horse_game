import SceneKit
import UIKit

/// Soft HT SoftWashRackBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFUBlooms(on: root)
        addHFUStems(on: root)
        addHFULeaves(on: root)
        addHFUBees(on: root)
        addHFUDew(on: root)
        addHFUGrass(on: root)
        addHFUButterfly(on: root)
        addHFUStone(on: root)
        addHFUSoil(on: root)
        addHFUCloth(on: root)
        addHFUBase(on: root)
        addHFUShadow(on: root)
        polishSoftWashRackBootMossCrestMaterials(on: root)
    }

    private static func addHFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFUStems(on root: SCNNode) {
        if root.childNode(withName: "htHFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFUBees(on root: SCNNode) {
        if root.childNode(withName: "htHFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFUDew(on root: SCNNode) {
        if root.childNode(withName: "htHFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFUStone(on root: SCNNode) {
        if root.childNode(withName: "htHFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFUBase(on root: SCNNode) {
        if root.childNode(withName: "htHFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
