import SceneKit
import UIKit

/// Soft HT SoftStableGutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableGutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQNBlooms(on: root)
        addGQNStems(on: root)
        addGQNLeaves(on: root)
        addGQNBees(on: root)
        addGQNDew(on: root)
        addGQNGrass(on: root)
        addGQNButterfly(on: root)
        addGQNStone(on: root)
        addGQNSoil(on: root)
        addGQNCloth(on: root)
        addGQNBase(on: root)
        addGQNShadow(on: root)
        polishSoftStableGutterMossCrestMaterials(on: root)
    }

    private static func addGQNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableGutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQNStems(on root: SCNNode) {
        if root.childNode(withName: "htGQNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableGutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableGutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQNBees(on root: SCNNode) {
        if root.childNode(withName: "htGQNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableGutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQNDew(on root: SCNNode) {
        if root.childNode(withName: "htGQNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableGutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableGutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableGutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQNStone(on root: SCNNode) {
        if root.childNode(withName: "htGQNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableGutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableGutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableGutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQNBase(on root: SCNNode) {
        if root.childNode(withName: "htGQNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableGutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableGutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableGutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
