import SceneKit
import UIKit

/// Soft HT SoftThreadlockerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadlockerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDNBlooms(on: root)
        addEDNStems(on: root)
        addEDNLeaves(on: root)
        addEDNBees(on: root)
        addEDNDew(on: root)
        addEDNGrass(on: root)
        addEDNButterfly(on: root)
        addEDNStone(on: root)
        addEDNSoil(on: root)
        addEDNCloth(on: root)
        addEDNBase(on: root)
        addEDNShadow(on: root)
        polishSoftThreadlockerMossCrestMaterials(on: root)
    }

    private static func addEDNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadlockerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDNStems(on root: SCNNode) {
        if root.childNode(withName: "htEDNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadlockerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadlockerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDNBees(on root: SCNNode) {
        if root.childNode(withName: "htEDNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadlockerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDNDew(on root: SCNNode) {
        if root.childNode(withName: "htEDNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadlockerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadlockerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadlockerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDNStone(on root: SCNNode) {
        if root.childNode(withName: "htEDNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadlockerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadlockerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadlockerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDNBase(on root: SCNNode) {
        if root.childNode(withName: "htEDNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadlockerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadlockerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadlockerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
