import SceneKit
import UIKit

/// Soft HT SoftRimDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHXBlooms(on: root)
        addKHXStems(on: root)
        addKHXLeaves(on: root)
        addKHXBees(on: root)
        addKHXDew(on: root)
        addKHXGrass(on: root)
        addKHXButterfly(on: root)
        addKHXStone(on: root)
        addKHXSoil(on: root)
        addKHXCloth(on: root)
        addKHXBase(on: root)
        addKHXShadow(on: root)
        polishSoftRimDryBarnMossCrestMaterials(on: root)
    }

    private static func addKHXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHXStems(on root: SCNNode) {
        if root.childNode(withName: "htKHXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHXBees(on root: SCNNode) {
        if root.childNode(withName: "htKHXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHXDew(on root: SCNNode) {
        if root.childNode(withName: "htKHXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHXStone(on root: SCNNode) {
        if root.childNode(withName: "htKHXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHXBase(on root: SCNNode) {
        if root.childNode(withName: "htKHXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
