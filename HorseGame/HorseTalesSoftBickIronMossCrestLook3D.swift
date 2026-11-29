import SceneKit
import UIKit

/// Soft HT SoftBickIronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBickIronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYVBlooms(on: root)
        addEYVStems(on: root)
        addEYVLeaves(on: root)
        addEYVBees(on: root)
        addEYVDew(on: root)
        addEYVGrass(on: root)
        addEYVButterfly(on: root)
        addEYVStone(on: root)
        addEYVSoil(on: root)
        addEYVCloth(on: root)
        addEYVBase(on: root)
        addEYVShadow(on: root)
        polishSoftBickIronMossCrestMaterials(on: root)
    }

    private static func addEYVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBickIronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYVStems(on root: SCNNode) {
        if root.childNode(withName: "htEYVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBickIronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBickIronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYVBees(on root: SCNNode) {
        if root.childNode(withName: "htEYVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBickIronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYVDew(on root: SCNNode) {
        if root.childNode(withName: "htEYVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBickIronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBickIronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBickIronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYVStone(on root: SCNNode) {
        if root.childNode(withName: "htEYVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBickIronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBickIronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBickIronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYVBase(on root: SCNNode) {
        if root.childNode(withName: "htEYVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBickIronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBickIronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBickIronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
