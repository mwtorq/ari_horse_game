import SceneKit
import UIKit

/// Soft HT SoftBankSwallowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBankSwallowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHNBlooms(on: root)
        addBHNStems(on: root)
        addBHNLeaves(on: root)
        addBHNBees(on: root)
        addBHNDew(on: root)
        addBHNGrass(on: root)
        addBHNButterfly(on: root)
        addBHNStone(on: root)
        addBHNSoil(on: root)
        addBHNCloth(on: root)
        addBHNBase(on: root)
        addBHNShadow(on: root)
        polishSoftBankSwallowMossCrestMaterials(on: root)
    }

    private static func addBHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBankSwallowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHNStems(on root: SCNNode) {
        if root.childNode(withName: "htBHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBankSwallowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBankSwallowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHNBees(on root: SCNNode) {
        if root.childNode(withName: "htBHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBankSwallowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHNDew(on root: SCNNode) {
        if root.childNode(withName: "htBHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBankSwallowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBankSwallowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBankSwallowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHNStone(on root: SCNNode) {
        if root.childNode(withName: "htBHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBankSwallowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBankSwallowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBankSwallowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHNBase(on root: SCNNode) {
        if root.childNode(withName: "htBHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBankSwallowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBankSwallowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBankSwallowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
