import SceneKit
import UIKit

/// Soft HT SoftChapsFullBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsFullBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGEBlooms(on: root)
        addIGEStems(on: root)
        addIGELeaves(on: root)
        addIGEBees(on: root)
        addIGEDew(on: root)
        addIGEGrass(on: root)
        addIGEButterfly(on: root)
        addIGEStone(on: root)
        addIGESoil(on: root)
        addIGECloth(on: root)
        addIGEBase(on: root)
        addIGEShadow(on: root)
        polishSoftChapsFullBarnMossCrestMaterials(on: root)
    }

    private static func addIGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsFullBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGEStems(on root: SCNNode) {
        if root.childNode(withName: "htIGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsFullBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsFullBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGEBees(on root: SCNNode) {
        if root.childNode(withName: "htIGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsFullBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGEDew(on root: SCNNode) {
        if root.childNode(withName: "htIGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsFullBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsFullBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsFullBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGEStone(on root: SCNNode) {
        if root.childNode(withName: "htIGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsFullBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGESoil(on root: SCNNode) {
        if root.childNode(withName: "htIGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsFullBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGECloth(on root: SCNNode) {
        if root.childNode(withName: "htIGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsFullBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGEBase(on root: SCNNode) {
        if root.childNode(withName: "htIGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsFullBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsFullBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsFullBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
