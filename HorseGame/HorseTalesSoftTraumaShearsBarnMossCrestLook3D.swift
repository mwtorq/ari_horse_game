import SceneKit
import UIKit

/// Soft HT SoftTraumaShearsBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTraumaShearsBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDZBlooms(on: root)
        addGDZStems(on: root)
        addGDZLeaves(on: root)
        addGDZBees(on: root)
        addGDZDew(on: root)
        addGDZGrass(on: root)
        addGDZButterfly(on: root)
        addGDZStone(on: root)
        addGDZSoil(on: root)
        addGDZCloth(on: root)
        addGDZBase(on: root)
        addGDZShadow(on: root)
        polishSoftTraumaShearsBarnMossCrestMaterials(on: root)
    }

    private static func addGDZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTraumaShearsBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDZStems(on root: SCNNode) {
        if root.childNode(withName: "htGDZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTraumaShearsBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTraumaShearsBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDZBees(on root: SCNNode) {
        if root.childNode(withName: "htGDZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTraumaShearsBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDZDew(on root: SCNNode) {
        if root.childNode(withName: "htGDZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTraumaShearsBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTraumaShearsBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTraumaShearsBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDZStone(on root: SCNNode) {
        if root.childNode(withName: "htGDZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTraumaShearsBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTraumaShearsBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTraumaShearsBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDZBase(on root: SCNNode) {
        if root.childNode(withName: "htGDZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTraumaShearsBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTraumaShearsBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTraumaShearsBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
