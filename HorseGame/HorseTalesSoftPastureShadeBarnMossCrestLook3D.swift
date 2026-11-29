import SceneKit
import UIKit

/// Soft HT SoftPastureShadeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureShadeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZNBlooms(on: root)
        addGZNStems(on: root)
        addGZNLeaves(on: root)
        addGZNBees(on: root)
        addGZNDew(on: root)
        addGZNGrass(on: root)
        addGZNButterfly(on: root)
        addGZNStone(on: root)
        addGZNSoil(on: root)
        addGZNCloth(on: root)
        addGZNBase(on: root)
        addGZNShadow(on: root)
        polishSoftPastureShadeBarnMossCrestMaterials(on: root)
    }

    private static func addGZNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureShadeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZNStems(on root: SCNNode) {
        if root.childNode(withName: "htGZNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureShadeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureShadeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZNBees(on root: SCNNode) {
        if root.childNode(withName: "htGZNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureShadeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZNDew(on root: SCNNode) {
        if root.childNode(withName: "htGZNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureShadeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureShadeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureShadeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZNStone(on root: SCNNode) {
        if root.childNode(withName: "htGZNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureShadeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureShadeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureShadeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZNBase(on root: SCNNode) {
        if root.childNode(withName: "htGZNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureShadeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureShadeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureShadeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
