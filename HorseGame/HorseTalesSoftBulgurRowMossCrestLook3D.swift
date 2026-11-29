import SceneKit
import UIKit

/// Soft HT SoftBulgurRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBulgurRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEKBlooms(on: root)
        addAEKStems(on: root)
        addAEKLeaves(on: root)
        addAEKBees(on: root)
        addAEKDew(on: root)
        addAEKGrass(on: root)
        addAEKButterfly(on: root)
        addAEKStone(on: root)
        addAEKSoil(on: root)
        addAEKCloth(on: root)
        addAEKBase(on: root)
        addAEKShadow(on: root)
        polishSoftBulgurRowMossCrestMaterials(on: root)
    }

    private static func addAEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBulgurRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEKStems(on root: SCNNode) {
        if root.childNode(withName: "htAEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBulgurRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBulgurRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEKBees(on root: SCNNode) {
        if root.childNode(withName: "htAEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBulgurRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEKDew(on root: SCNNode) {
        if root.childNode(withName: "htAEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBulgurRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBulgurRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBulgurRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEKStone(on root: SCNNode) {
        if root.childNode(withName: "htAEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBulgurRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBulgurRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBulgurRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEKBase(on root: SCNNode) {
        if root.childNode(withName: "htAEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBulgurRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBulgurRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBulgurRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
