import SceneKit
import UIKit

/// Soft HT SoftBridlePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridlePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOHBlooms(on: root)
        addHOHStems(on: root)
        addHOHLeaves(on: root)
        addHOHBees(on: root)
        addHOHDew(on: root)
        addHOHGrass(on: root)
        addHOHButterfly(on: root)
        addHOHStone(on: root)
        addHOHSoil(on: root)
        addHOHCloth(on: root)
        addHOHBase(on: root)
        addHOHShadow(on: root)
        polishSoftBridlePadMossCrestMaterials(on: root)
    }

    private static func addHOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridlePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOHStems(on root: SCNNode) {
        if root.childNode(withName: "htHOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridlePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridlePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOHBees(on root: SCNNode) {
        if root.childNode(withName: "htHOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridlePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOHDew(on root: SCNNode) {
        if root.childNode(withName: "htHOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridlePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridlePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridlePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOHStone(on root: SCNNode) {
        if root.childNode(withName: "htHOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridlePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridlePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridlePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOHBase(on root: SCNNode) {
        if root.childNode(withName: "htHOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridlePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridlePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridlePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
