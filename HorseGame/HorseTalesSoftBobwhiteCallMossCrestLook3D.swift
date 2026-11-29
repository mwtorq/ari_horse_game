import SceneKit
import UIKit

/// Soft HT SoftBobwhiteCallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobwhiteCallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNBBlooms(on: root)
        addBNBStems(on: root)
        addBNBLeaves(on: root)
        addBNBBees(on: root)
        addBNBDew(on: root)
        addBNBGrass(on: root)
        addBNBButterfly(on: root)
        addBNBStone(on: root)
        addBNBSoil(on: root)
        addBNBCloth(on: root)
        addBNBBase(on: root)
        addBNBShadow(on: root)
        polishSoftBobwhiteCallMossCrestMaterials(on: root)
    }

    private static func addBNBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobwhiteCallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNBStems(on root: SCNNode) {
        if root.childNode(withName: "htBNBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobwhiteCallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobwhiteCallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNBBees(on root: SCNNode) {
        if root.childNode(withName: "htBNBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobwhiteCallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNBDew(on root: SCNNode) {
        if root.childNode(withName: "htBNBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobwhiteCallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobwhiteCallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobwhiteCallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNBStone(on root: SCNNode) {
        if root.childNode(withName: "htBNBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobwhiteCallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobwhiteCallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobwhiteCallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNBBase(on root: SCNNode) {
        if root.childNode(withName: "htBNBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobwhiteCallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobwhiteCallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobwhiteCallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
