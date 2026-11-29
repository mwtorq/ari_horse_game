import SceneKit
import UIKit

/// Soft HT SoftPlaqueSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXUBlooms(on: root)
        addIXUStems(on: root)
        addIXULeaves(on: root)
        addIXUBees(on: root)
        addIXUDew(on: root)
        addIXUGrass(on: root)
        addIXUButterfly(on: root)
        addIXUStone(on: root)
        addIXUSoil(on: root)
        addIXUCloth(on: root)
        addIXUBase(on: root)
        addIXUShadow(on: root)
        polishSoftPlaqueSprayMossCrestMaterials(on: root)
    }

    private static func addIXUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXUStems(on root: SCNNode) {
        if root.childNode(withName: "htIXUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXUBees(on root: SCNNode) {
        if root.childNode(withName: "htIXUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXUDew(on root: SCNNode) {
        if root.childNode(withName: "htIXUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXUStone(on root: SCNNode) {
        if root.childNode(withName: "htIXUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXUBase(on root: SCNNode) {
        if root.childNode(withName: "htIXUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
