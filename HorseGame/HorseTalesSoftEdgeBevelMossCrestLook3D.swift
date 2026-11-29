import SceneKit
import UIKit

/// Soft HT SoftEdgeBevelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeBevelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKNBlooms(on: root)
        addKKNStems(on: root)
        addKKNLeaves(on: root)
        addKKNBees(on: root)
        addKKNDew(on: root)
        addKKNGrass(on: root)
        addKKNButterfly(on: root)
        addKKNStone(on: root)
        addKKNSoil(on: root)
        addKKNCloth(on: root)
        addKKNBase(on: root)
        addKKNShadow(on: root)
        polishSoftEdgeBevelMossCrestMaterials(on: root)
    }

    private static func addKKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeBevelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKNStems(on root: SCNNode) {
        if root.childNode(withName: "htKKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeBevelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeBevelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKNBees(on root: SCNNode) {
        if root.childNode(withName: "htKKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeBevelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKNDew(on root: SCNNode) {
        if root.childNode(withName: "htKKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeBevelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeBevelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeBevelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKNStone(on root: SCNNode) {
        if root.childNode(withName: "htKKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeBevelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeBevelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeBevelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKNBase(on root: SCNNode) {
        if root.childNode(withName: "htKKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeBevelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeBevelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeBevelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
