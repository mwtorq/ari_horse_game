import SceneKit
import UIKit

/// Soft HT SoftManurePileBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManurePileBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXSBlooms(on: root)
        addGXSStems(on: root)
        addGXSLeaves(on: root)
        addGXSBees(on: root)
        addGXSDew(on: root)
        addGXSGrass(on: root)
        addGXSButterfly(on: root)
        addGXSStone(on: root)
        addGXSSoil(on: root)
        addGXSCloth(on: root)
        addGXSBase(on: root)
        addGXSShadow(on: root)
        polishSoftManurePileBarnMossCrestMaterials(on: root)
    }

    private static func addGXSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softManurePileBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXSStems(on root: SCNNode) {
        if root.childNode(withName: "htGXSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softManurePileBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softManurePileBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXSBees(on root: SCNNode) {
        if root.childNode(withName: "htGXSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softManurePileBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXSDew(on root: SCNNode) {
        if root.childNode(withName: "htGXSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softManurePileBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softManurePileBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softManurePileBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXSStone(on root: SCNNode) {
        if root.childNode(withName: "htGXSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softManurePileBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManurePileBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManurePileBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXSBase(on root: SCNNode) {
        if root.childNode(withName: "htGXSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManurePileBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManurePileBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManurePileBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
