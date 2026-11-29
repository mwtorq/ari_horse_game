import SceneKit
import UIKit

/// Soft HT SoftScreenHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScreenHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZUBlooms(on: root)
        addDZUStems(on: root)
        addDZULeaves(on: root)
        addDZUBees(on: root)
        addDZUDew(on: root)
        addDZUGrass(on: root)
        addDZUButterfly(on: root)
        addDZUStone(on: root)
        addDZUSoil(on: root)
        addDZUCloth(on: root)
        addDZUBase(on: root)
        addDZUShadow(on: root)
        polishSoftScreenHookMossCrestMaterials(on: root)
    }

    private static func addDZUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScreenHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZUStems(on root: SCNNode) {
        if root.childNode(withName: "htDZUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScreenHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScreenHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZUBees(on root: SCNNode) {
        if root.childNode(withName: "htDZUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScreenHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZUDew(on root: SCNNode) {
        if root.childNode(withName: "htDZUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScreenHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScreenHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScreenHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZUStone(on root: SCNNode) {
        if root.childNode(withName: "htDZUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScreenHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScreenHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScreenHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZUBase(on root: SCNNode) {
        if root.childNode(withName: "htDZUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScreenHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScreenHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScreenHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
