import SceneKit
import UIKit

/// Soft HT SoftCrimpingToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrimpingToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWRBlooms(on: root)
        addCWRStems(on: root)
        addCWRLeaves(on: root)
        addCWRBees(on: root)
        addCWRDew(on: root)
        addCWRGrass(on: root)
        addCWRButterfly(on: root)
        addCWRStone(on: root)
        addCWRSoil(on: root)
        addCWRCloth(on: root)
        addCWRBase(on: root)
        addCWRShadow(on: root)
        polishSoftCrimpingToolMossCrestMaterials(on: root)
    }

    private static func addCWRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrimpingToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWRStems(on root: SCNNode) {
        if root.childNode(withName: "htCWRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrimpingToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrimpingToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWRBees(on root: SCNNode) {
        if root.childNode(withName: "htCWRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrimpingToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWRDew(on root: SCNNode) {
        if root.childNode(withName: "htCWRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrimpingToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrimpingToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrimpingToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWRStone(on root: SCNNode) {
        if root.childNode(withName: "htCWRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrimpingToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrimpingToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrimpingToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWRBase(on root: SCNNode) {
        if root.childNode(withName: "htCWRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrimpingToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWRShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrimpingToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrimpingToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
