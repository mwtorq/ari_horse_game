import SceneKit
import UIKit

/// Soft HT SoftCrownPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUNBlooms(on: root)
        addBUNStems(on: root)
        addBUNLeaves(on: root)
        addBUNBees(on: root)
        addBUNDew(on: root)
        addBUNGrass(on: root)
        addBUNButterfly(on: root)
        addBUNStone(on: root)
        addBUNSoil(on: root)
        addBUNCloth(on: root)
        addBUNBase(on: root)
        addBUNShadow(on: root)
        polishSoftCrownPadMossCrestMaterials(on: root)
    }

    private static func addBUNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUNStems(on root: SCNNode) {
        if root.childNode(withName: "htBUNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUNBees(on root: SCNNode) {
        if root.childNode(withName: "htBUNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUNDew(on root: SCNNode) {
        if root.childNode(withName: "htBUNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUNStone(on root: SCNNode) {
        if root.childNode(withName: "htBUNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUNBase(on root: SCNNode) {
        if root.childNode(withName: "htBUNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUNShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
