import SceneKit
import UIKit

/// Soft HT SoftSunflowerRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunflowerRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFNBlooms(on: root)
        addAFNStems(on: root)
        addAFNLeaves(on: root)
        addAFNBees(on: root)
        addAFNDew(on: root)
        addAFNGrass(on: root)
        addAFNButterfly(on: root)
        addAFNStone(on: root)
        addAFNSoil(on: root)
        addAFNCloth(on: root)
        addAFNBase(on: root)
        addAFNShadow(on: root)
        polishSoftSunflowerRowMossCrestMaterials(on: root)
    }

    private static func addAFNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunflowerRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFNStems(on root: SCNNode) {
        if root.childNode(withName: "htAFNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunflowerRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunflowerRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFNBees(on root: SCNNode) {
        if root.childNode(withName: "htAFNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunflowerRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFNDew(on root: SCNNode) {
        if root.childNode(withName: "htAFNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunflowerRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunflowerRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunflowerRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFNStone(on root: SCNNode) {
        if root.childNode(withName: "htAFNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunflowerRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSunflowerRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSunflowerRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFNBase(on root: SCNNode) {
        if root.childNode(withName: "htAFNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSunflowerRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSunflowerRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunflowerRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
