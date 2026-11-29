import SceneKit
import UIKit

/// Soft HT SoftWreathSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFEBlooms(on: root)
        addJFEStems(on: root)
        addJFELeaves(on: root)
        addJFEBees(on: root)
        addJFEDew(on: root)
        addJFEGrass(on: root)
        addJFEButterfly(on: root)
        addJFEStone(on: root)
        addJFESoil(on: root)
        addJFECloth(on: root)
        addJFEBase(on: root)
        addJFEShadow(on: root)
        polishSoftWreathSprayMossCrestMaterials(on: root)
    }

    private static func addJFEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFEStems(on root: SCNNode) {
        if root.childNode(withName: "htJFEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFEBees(on root: SCNNode) {
        if root.childNode(withName: "htJFEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFEDew(on root: SCNNode) {
        if root.childNode(withName: "htJFEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFEStone(on root: SCNNode) {
        if root.childNode(withName: "htJFEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFESoil(on root: SCNNode) {
        if root.childNode(withName: "htJFESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFECloth(on root: SCNNode) {
        if root.childNode(withName: "htJFECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFEBase(on root: SCNNode) {
        if root.childNode(withName: "htJFEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
