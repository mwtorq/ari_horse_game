import SceneKit
import UIKit

/// Soft HT SoftGrapeArborMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrapeArborMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOOBlooms(on: root)
        addAOOStems(on: root)
        addAOOLeaves(on: root)
        addAOOBees(on: root)
        addAOODew(on: root)
        addAOOGrass(on: root)
        addAOOButterfly(on: root)
        addAOOStone(on: root)
        addAOOSoil(on: root)
        addAOOCloth(on: root)
        addAOOBase(on: root)
        addAOOShadow(on: root)
        polishSoftGrapeArborMossCrestMaterials(on: root)
    }

    private static func addAOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrapeArborMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOOStems(on root: SCNNode) {
        if root.childNode(withName: "htAOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrapeArborMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrapeArborMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOOBees(on root: SCNNode) {
        if root.childNode(withName: "htAOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrapeArborMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOODew(on root: SCNNode) {
        if root.childNode(withName: "htAOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrapeArborMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrapeArborMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrapeArborMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOOStone(on root: SCNNode) {
        if root.childNode(withName: "htAOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrapeArborMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrapeArborMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrapeArborMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOOBase(on root: SCNNode) {
        if root.childNode(withName: "htAOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrapeArborMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrapeArborMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrapeArborMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
