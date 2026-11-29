import SceneKit
import UIKit

/// Soft HT SoftBoothCurtainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoothCurtainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEONBlooms(on: root)
        addEONStems(on: root)
        addEONLeaves(on: root)
        addEONBees(on: root)
        addEONDew(on: root)
        addEONGrass(on: root)
        addEONButterfly(on: root)
        addEONStone(on: root)
        addEONSoil(on: root)
        addEONCloth(on: root)
        addEONBase(on: root)
        addEONShadow(on: root)
        polishSoftBoothCurtainMossCrestMaterials(on: root)
    }

    private static func addEONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoothCurtainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEONStems(on root: SCNNode) {
        if root.childNode(withName: "htEONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoothCurtainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoothCurtainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEONBees(on root: SCNNode) {
        if root.childNode(withName: "htEONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoothCurtainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEONDew(on root: SCNNode) {
        if root.childNode(withName: "htEONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoothCurtainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEONGrass(on root: SCNNode) {
        if root.childNode(withName: "htEONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoothCurtainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoothCurtainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEONStone(on root: SCNNode) {
        if root.childNode(withName: "htEONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoothCurtainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEONSoil(on root: SCNNode) {
        if root.childNode(withName: "htEONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoothCurtainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEONCloth(on root: SCNNode) {
        if root.childNode(withName: "htEONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoothCurtainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEONBase(on root: SCNNode) {
        if root.childNode(withName: "htEONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoothCurtainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEONShadow(on root: SCNNode) {
        if root.childNode(withName: "htEONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEONShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoothCurtainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoothCurtainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
