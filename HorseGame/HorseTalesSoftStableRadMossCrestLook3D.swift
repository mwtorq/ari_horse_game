import SceneKit
import UIKit

/// Soft HT SoftStableRadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableRadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSNBlooms(on: root)
        addGSNStems(on: root)
        addGSNLeaves(on: root)
        addGSNBees(on: root)
        addGSNDew(on: root)
        addGSNGrass(on: root)
        addGSNButterfly(on: root)
        addGSNStone(on: root)
        addGSNSoil(on: root)
        addGSNCloth(on: root)
        addGSNBase(on: root)
        addGSNShadow(on: root)
        polishSoftStableRadMossCrestMaterials(on: root)
    }

    private static func addGSNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableRadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSNStems(on root: SCNNode) {
        if root.childNode(withName: "htGSNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableRadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableRadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSNBees(on root: SCNNode) {
        if root.childNode(withName: "htGSNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableRadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSNDew(on root: SCNNode) {
        if root.childNode(withName: "htGSNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableRadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableRadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableRadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSNStone(on root: SCNNode) {
        if root.childNode(withName: "htGSNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableRadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableRadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableRadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSNBase(on root: SCNNode) {
        if root.childNode(withName: "htGSNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableRadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableRadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableRadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
