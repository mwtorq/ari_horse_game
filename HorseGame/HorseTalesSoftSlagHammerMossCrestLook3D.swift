import SceneKit
import UIKit

/// Soft HT SoftSlagHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlagHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHNBlooms(on: root)
        addEHNStems(on: root)
        addEHNLeaves(on: root)
        addEHNBees(on: root)
        addEHNDew(on: root)
        addEHNGrass(on: root)
        addEHNButterfly(on: root)
        addEHNStone(on: root)
        addEHNSoil(on: root)
        addEHNCloth(on: root)
        addEHNBase(on: root)
        addEHNShadow(on: root)
        polishSoftSlagHammerMossCrestMaterials(on: root)
    }

    private static func addEHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlagHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHNStems(on root: SCNNode) {
        if root.childNode(withName: "htEHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlagHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlagHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHNBees(on root: SCNNode) {
        if root.childNode(withName: "htEHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlagHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHNDew(on root: SCNNode) {
        if root.childNode(withName: "htEHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlagHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlagHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlagHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHNStone(on root: SCNNode) {
        if root.childNode(withName: "htEHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlagHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlagHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlagHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHNBase(on root: SCNNode) {
        if root.childNode(withName: "htEHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlagHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlagHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlagHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
