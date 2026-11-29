import SceneKit
import UIKit

/// Soft HT SoftThroatlatchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThroatlatchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKHBlooms(on: root)
        addFKHStems(on: root)
        addFKHLeaves(on: root)
        addFKHBees(on: root)
        addFKHDew(on: root)
        addFKHGrass(on: root)
        addFKHButterfly(on: root)
        addFKHStone(on: root)
        addFKHSoil(on: root)
        addFKHCloth(on: root)
        addFKHBase(on: root)
        addFKHShadow(on: root)
        polishSoftThroatlatchBarnMossCrestMaterials(on: root)
    }

    private static func addFKHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThroatlatchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKHStems(on root: SCNNode) {
        if root.childNode(withName: "htFKHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThroatlatchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThroatlatchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKHBees(on root: SCNNode) {
        if root.childNode(withName: "htFKHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThroatlatchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKHDew(on root: SCNNode) {
        if root.childNode(withName: "htFKHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThroatlatchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThroatlatchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThroatlatchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKHStone(on root: SCNNode) {
        if root.childNode(withName: "htFKHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThroatlatchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThroatlatchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThroatlatchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKHBase(on root: SCNNode) {
        if root.childNode(withName: "htFKHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThroatlatchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThroatlatchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThroatlatchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
