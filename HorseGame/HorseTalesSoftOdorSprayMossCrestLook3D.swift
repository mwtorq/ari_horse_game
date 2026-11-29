import SceneKit
import UIKit

/// Soft HT SoftOdorSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOdorSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFVBlooms(on: root)
        addBFVStems(on: root)
        addBFVLeaves(on: root)
        addBFVBees(on: root)
        addBFVDew(on: root)
        addBFVGrass(on: root)
        addBFVButterfly(on: root)
        addBFVStone(on: root)
        addBFVSoil(on: root)
        addBFVCloth(on: root)
        addBFVBase(on: root)
        addBFVShadow(on: root)
        polishSoftOdorSprayMossCrestMaterials(on: root)
    }

    private static func addBFVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOdorSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFVStems(on root: SCNNode) {
        if root.childNode(withName: "htBFVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOdorSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOdorSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFVBees(on root: SCNNode) {
        if root.childNode(withName: "htBFVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOdorSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFVDew(on root: SCNNode) {
        if root.childNode(withName: "htBFVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOdorSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOdorSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOdorSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFVStone(on root: SCNNode) {
        if root.childNode(withName: "htBFVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOdorSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOdorSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOdorSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFVBase(on root: SCNNode) {
        if root.childNode(withName: "htBFVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOdorSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOdorSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOdorSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
