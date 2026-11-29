import SceneKit
import UIKit

/// Soft HT SoftNylonHalterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNylonHalterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZHBlooms(on: root)
        addFZHStems(on: root)
        addFZHLeaves(on: root)
        addFZHBees(on: root)
        addFZHDew(on: root)
        addFZHGrass(on: root)
        addFZHButterfly(on: root)
        addFZHStone(on: root)
        addFZHSoil(on: root)
        addFZHCloth(on: root)
        addFZHBase(on: root)
        addFZHShadow(on: root)
        polishSoftNylonHalterBarnMossCrestMaterials(on: root)
    }

    private static func addFZHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNylonHalterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZHStems(on root: SCNNode) {
        if root.childNode(withName: "htFZHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNylonHalterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNylonHalterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZHBees(on root: SCNNode) {
        if root.childNode(withName: "htFZHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNylonHalterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZHDew(on root: SCNNode) {
        if root.childNode(withName: "htFZHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNylonHalterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNylonHalterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNylonHalterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZHStone(on root: SCNNode) {
        if root.childNode(withName: "htFZHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNylonHalterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNylonHalterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNylonHalterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZHBase(on root: SCNNode) {
        if root.childNode(withName: "htFZHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNylonHalterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNylonHalterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNylonHalterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
