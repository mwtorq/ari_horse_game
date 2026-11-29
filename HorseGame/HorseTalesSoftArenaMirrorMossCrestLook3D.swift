import SceneKit
import UIKit

/// Soft HT SoftArenaMirrorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaMirrorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZLBlooms(on: root)
        addAZLStems(on: root)
        addAZLLeaves(on: root)
        addAZLBees(on: root)
        addAZLDew(on: root)
        addAZLGrass(on: root)
        addAZLButterfly(on: root)
        addAZLStone(on: root)
        addAZLSoil(on: root)
        addAZLCloth(on: root)
        addAZLBase(on: root)
        addAZLShadow(on: root)
        polishSoftArenaMirrorMossCrestMaterials(on: root)
    }

    private static func addAZLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaMirrorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZLStems(on root: SCNNode) {
        if root.childNode(withName: "htAZLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaMirrorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaMirrorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZLBees(on root: SCNNode) {
        if root.childNode(withName: "htAZLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaMirrorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZLDew(on root: SCNNode) {
        if root.childNode(withName: "htAZLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaMirrorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaMirrorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaMirrorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZLStone(on root: SCNNode) {
        if root.childNode(withName: "htAZLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaMirrorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaMirrorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaMirrorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZLBase(on root: SCNNode) {
        if root.childNode(withName: "htAZLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaMirrorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaMirrorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaMirrorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
