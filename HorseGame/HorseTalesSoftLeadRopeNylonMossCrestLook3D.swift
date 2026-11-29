import SceneKit
import UIKit

/// Soft HT SoftLeadRopeNylonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadRopeNylonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRHBlooms(on: root)
        addFRHStems(on: root)
        addFRHLeaves(on: root)
        addFRHBees(on: root)
        addFRHDew(on: root)
        addFRHGrass(on: root)
        addFRHButterfly(on: root)
        addFRHStone(on: root)
        addFRHSoil(on: root)
        addFRHCloth(on: root)
        addFRHBase(on: root)
        addFRHShadow(on: root)
        polishSoftLeadRopeNylonMossCrestMaterials(on: root)
    }

    private static func addFRHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadRopeNylonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRHStems(on root: SCNNode) {
        if root.childNode(withName: "htFRHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadRopeNylonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadRopeNylonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRHBees(on root: SCNNode) {
        if root.childNode(withName: "htFRHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadRopeNylonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRHDew(on root: SCNNode) {
        if root.childNode(withName: "htFRHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadRopeNylonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadRopeNylonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadRopeNylonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRHStone(on root: SCNNode) {
        if root.childNode(withName: "htFRHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadRopeNylonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeadRopeNylonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeadRopeNylonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRHBase(on root: SCNNode) {
        if root.childNode(withName: "htFRHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeadRopeNylonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeadRopeNylonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadRopeNylonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
