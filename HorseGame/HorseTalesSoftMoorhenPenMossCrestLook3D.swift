import SceneKit
import UIKit

/// Soft HT SoftMoorhenPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoorhenPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNWBlooms(on: root)
        addBNWStems(on: root)
        addBNWLeaves(on: root)
        addBNWBees(on: root)
        addBNWDew(on: root)
        addBNWGrass(on: root)
        addBNWButterfly(on: root)
        addBNWStone(on: root)
        addBNWSoil(on: root)
        addBNWCloth(on: root)
        addBNWBase(on: root)
        addBNWShadow(on: root)
        polishSoftMoorhenPenMossCrestMaterials(on: root)
    }

    private static func addBNWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoorhenPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNWStems(on root: SCNNode) {
        if root.childNode(withName: "htBNWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoorhenPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoorhenPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNWBees(on root: SCNNode) {
        if root.childNode(withName: "htBNWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoorhenPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNWDew(on root: SCNNode) {
        if root.childNode(withName: "htBNWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoorhenPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoorhenPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoorhenPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNWStone(on root: SCNNode) {
        if root.childNode(withName: "htBNWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoorhenPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMoorhenPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMoorhenPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNWBase(on root: SCNNode) {
        if root.childNode(withName: "htBNWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMoorhenPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMoorhenPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoorhenPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
