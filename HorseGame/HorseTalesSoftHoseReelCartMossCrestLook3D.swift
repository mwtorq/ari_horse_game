import SceneKit
import UIKit

/// Soft HT SoftHoseReelCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseReelCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNHBlooms(on: root)
        addDNHStems(on: root)
        addDNHLeaves(on: root)
        addDNHBees(on: root)
        addDNHDew(on: root)
        addDNHGrass(on: root)
        addDNHButterfly(on: root)
        addDNHStone(on: root)
        addDNHSoil(on: root)
        addDNHCloth(on: root)
        addDNHBase(on: root)
        addDNHShadow(on: root)
        polishSoftHoseReelCartMossCrestMaterials(on: root)
    }

    private static func addDNHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseReelCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNHStems(on root: SCNNode) {
        if root.childNode(withName: "htDNHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseReelCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseReelCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNHBees(on root: SCNNode) {
        if root.childNode(withName: "htDNHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseReelCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNHDew(on root: SCNNode) {
        if root.childNode(withName: "htDNHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseReelCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseReelCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseReelCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNHStone(on root: SCNNode) {
        if root.childNode(withName: "htDNHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseReelCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoseReelCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoseReelCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNHBase(on root: SCNNode) {
        if root.childNode(withName: "htDNHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoseReelCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoseReelCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseReelCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
