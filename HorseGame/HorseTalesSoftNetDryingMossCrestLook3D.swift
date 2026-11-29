import SceneKit
import UIKit

/// Soft HT SoftNetDryingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNetDryingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKmxBlooms(on: root)
        addKmxStems(on: root)
        addKmxLeaves(on: root)
        addKmxBees(on: root)
        addKmxDew(on: root)
        addKmxGrass(on: root)
        addKmxButterfly(on: root)
        addKmxStone(on: root)
        addKmxSoil(on: root)
        addKmxCloth(on: root)
        addKmxBase(on: root)
        addKmxShadow(on: root)
        polishSoftNetDryingMossCrestMaterials(on: root)
    }

    private static func addKmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNetDryingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmxStems(on root: SCNNode) {
        if root.childNode(withName: "htKmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNetDryingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNetDryingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKmxBees(on root: SCNNode) {
        if root.childNode(withName: "htKmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNetDryingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmxDew(on root: SCNNode) {
        if root.childNode(withName: "htKmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNetDryingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htKmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNetDryingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNetDryingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmxStone(on root: SCNNode) {
        if root.childNode(withName: "htKmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNetDryingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htKmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNetDryingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htKmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNetDryingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmxBase(on root: SCNNode) {
        if root.childNode(withName: "htKmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNetDryingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htKmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNetDryingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNetDryingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
