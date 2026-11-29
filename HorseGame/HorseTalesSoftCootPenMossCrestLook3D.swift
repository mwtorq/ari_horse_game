import SceneKit
import UIKit

/// Soft HT SoftCootPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCootPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNVBlooms(on: root)
        addBNVStems(on: root)
        addBNVLeaves(on: root)
        addBNVBees(on: root)
        addBNVDew(on: root)
        addBNVGrass(on: root)
        addBNVButterfly(on: root)
        addBNVStone(on: root)
        addBNVSoil(on: root)
        addBNVCloth(on: root)
        addBNVBase(on: root)
        addBNVShadow(on: root)
        polishSoftCootPenMossCrestMaterials(on: root)
    }

    private static func addBNVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCootPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNVStems(on root: SCNNode) {
        if root.childNode(withName: "htBNVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCootPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCootPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNVBees(on root: SCNNode) {
        if root.childNode(withName: "htBNVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCootPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNVDew(on root: SCNNode) {
        if root.childNode(withName: "htBNVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCootPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCootPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCootPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNVStone(on root: SCNNode) {
        if root.childNode(withName: "htBNVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCootPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCootPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCootPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNVBase(on root: SCNNode) {
        if root.childNode(withName: "htBNVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCootPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCootPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCootPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
