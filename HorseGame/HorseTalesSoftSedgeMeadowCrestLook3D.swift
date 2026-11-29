import SceneKit
import UIKit

/// Soft HT SoftSedgeMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSedgeMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSdgBlooms(on: root)
        addSdgStems(on: root)
        addSdgLeaves(on: root)
        addSdgBees(on: root)
        addSdgDew(on: root)
        addSdgGrass(on: root)
        addSdgButterfly(on: root)
        addSdgStone(on: root)
        addSdgSoil(on: root)
        addSdgCloth(on: root)
        addSdgBase(on: root)
        addSdgShadow(on: root)
        polishSoftSedgeMeadowCrestMaterials(on: root)
    }

    private static func addSdgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSdgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSedgeMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdgStems(on root: SCNNode) {
        if root.childNode(withName: "htSdgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSedgeMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSdgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSedgeMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSdgBees(on root: SCNNode) {
        if root.childNode(withName: "htSdgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSedgeMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdgDew(on root: SCNNode) {
        if root.childNode(withName: "htSdgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSedgeMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSdgGrass(on root: SCNNode) {
        if root.childNode(withName: "htSdgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSedgeMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSdgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSdgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSedgeMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdgStone(on root: SCNNode) {
        if root.childNode(withName: "htSdgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSedgeMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdgSoil(on root: SCNNode) {
        if root.childNode(withName: "htSdgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSedgeMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdgCloth(on root: SCNNode) {
        if root.childNode(withName: "htSdgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSedgeMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdgBase(on root: SCNNode) {
        if root.childNode(withName: "htSdgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSedgeMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdgShadow(on root: SCNNode) {
        if root.childNode(withName: "htSdgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSedgeMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSedgeMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
