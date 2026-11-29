import SceneKit
import UIKit

/// Soft HT SoftMartingaleTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXZBlooms(on: root)
        addHXZStems(on: root)
        addHXZLeaves(on: root)
        addHXZBees(on: root)
        addHXZDew(on: root)
        addHXZGrass(on: root)
        addHXZButterfly(on: root)
        addHXZStone(on: root)
        addHXZSoil(on: root)
        addHXZCloth(on: root)
        addHXZBase(on: root)
        addHXZShadow(on: root)
        polishSoftMartingaleTowelMossCrestMaterials(on: root)
    }

    private static func addHXZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXZStems(on root: SCNNode) {
        if root.childNode(withName: "htHXZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXZBees(on root: SCNNode) {
        if root.childNode(withName: "htHXZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXZDew(on root: SCNNode) {
        if root.childNode(withName: "htHXZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXZStone(on root: SCNNode) {
        if root.childNode(withName: "htHXZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXZBase(on root: SCNNode) {
        if root.childNode(withName: "htHXZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
