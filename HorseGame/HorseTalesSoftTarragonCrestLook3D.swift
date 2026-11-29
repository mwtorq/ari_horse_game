import SceneKit
import UIKit

/// Soft HT SoftTarragonCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTarragonCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTasBlooms(on: root)
        addTasStems(on: root)
        addTasLeaves(on: root)
        addTasBees(on: root)
        addTasDew(on: root)
        addTasGrass(on: root)
        addTasButterfly(on: root)
        addTasStone(on: root)
        addTasSoil(on: root)
        addTasCloth(on: root)
        addTasBase(on: root)
        addTasShadow(on: root)
        polishSoftTarragonCrestMaterials(on: root)
    }

    private static func addTasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTarragonCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTasStems(on root: SCNNode) {
        if root.childNode(withName: "htTasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTarragonCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTarragonCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTasBees(on root: SCNNode) {
        if root.childNode(withName: "htTasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTarragonCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTasDew(on root: SCNNode) {
        if root.childNode(withName: "htTasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTarragonCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTasGrass(on root: SCNNode) {
        if root.childNode(withName: "htTasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTarragonCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTarragonCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTasStone(on root: SCNNode) {
        if root.childNode(withName: "htTasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTarragonCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTasSoil(on root: SCNNode) {
        if root.childNode(withName: "htTasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTarragonCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTasCloth(on root: SCNNode) {
        if root.childNode(withName: "htTasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTarragonCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTasBase(on root: SCNNode) {
        if root.childNode(withName: "htTasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTarragonCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTasShadow(on root: SCNNode) {
        if root.childNode(withName: "htTasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTasShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTarragonCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTarragonCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
