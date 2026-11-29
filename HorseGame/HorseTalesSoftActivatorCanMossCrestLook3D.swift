import SceneKit
import UIKit

/// Soft HT SoftActivatorCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftActivatorCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPUBlooms(on: root)
        addEPUStems(on: root)
        addEPULeaves(on: root)
        addEPUBees(on: root)
        addEPUDew(on: root)
        addEPUGrass(on: root)
        addEPUButterfly(on: root)
        addEPUStone(on: root)
        addEPUSoil(on: root)
        addEPUCloth(on: root)
        addEPUBase(on: root)
        addEPUShadow(on: root)
        polishSoftActivatorCanMossCrestMaterials(on: root)
    }

    private static func addEPUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softActivatorCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPUStems(on root: SCNNode) {
        if root.childNode(withName: "htEPUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softActivatorCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softActivatorCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPUBees(on root: SCNNode) {
        if root.childNode(withName: "htEPUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softActivatorCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPUDew(on root: SCNNode) {
        if root.childNode(withName: "htEPUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softActivatorCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softActivatorCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softActivatorCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPUStone(on root: SCNNode) {
        if root.childNode(withName: "htEPUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softActivatorCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softActivatorCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softActivatorCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPUBase(on root: SCNNode) {
        if root.childNode(withName: "htEPUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softActivatorCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softActivatorCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftActivatorCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
