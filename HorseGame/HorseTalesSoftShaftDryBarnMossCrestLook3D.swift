import SceneKit
import UIKit

/// Soft HT SoftShaftDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGRBlooms(on: root)
        addKGRStems(on: root)
        addKGRLeaves(on: root)
        addKGRBees(on: root)
        addKGRDew(on: root)
        addKGRGrass(on: root)
        addKGRButterfly(on: root)
        addKGRStone(on: root)
        addKGRSoil(on: root)
        addKGRCloth(on: root)
        addKGRBase(on: root)
        addKGRShadow(on: root)
        polishSoftShaftDryBarnMossCrestMaterials(on: root)
    }

    private static func addKGRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGRStems(on root: SCNNode) {
        if root.childNode(withName: "htKGRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGRBees(on root: SCNNode) {
        if root.childNode(withName: "htKGRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGRDew(on root: SCNNode) {
        if root.childNode(withName: "htKGRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGRStone(on root: SCNNode) {
        if root.childNode(withName: "htKGRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGRBase(on root: SCNNode) {
        if root.childNode(withName: "htKGRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
