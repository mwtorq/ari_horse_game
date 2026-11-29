import SceneKit
import UIKit

/// Soft HT SoftCrimpToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrimpToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEIBlooms(on: root)
        addEEIStems(on: root)
        addEEILeaves(on: root)
        addEEIBees(on: root)
        addEEIDew(on: root)
        addEEIGrass(on: root)
        addEEIButterfly(on: root)
        addEEIStone(on: root)
        addEEISoil(on: root)
        addEEICloth(on: root)
        addEEIBase(on: root)
        addEEIShadow(on: root)
        polishSoftCrimpToolMossCrestMaterials(on: root)
    }

    private static func addEEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrimpToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEIStems(on root: SCNNode) {
        if root.childNode(withName: "htEEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrimpToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrimpToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEIBees(on root: SCNNode) {
        if root.childNode(withName: "htEEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrimpToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEIDew(on root: SCNNode) {
        if root.childNode(withName: "htEEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrimpToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrimpToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrimpToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEIStone(on root: SCNNode) {
        if root.childNode(withName: "htEEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrimpToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEISoil(on root: SCNNode) {
        if root.childNode(withName: "htEEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrimpToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEICloth(on root: SCNNode) {
        if root.childNode(withName: "htEEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrimpToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEIBase(on root: SCNNode) {
        if root.childNode(withName: "htEEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrimpToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrimpToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrimpToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
