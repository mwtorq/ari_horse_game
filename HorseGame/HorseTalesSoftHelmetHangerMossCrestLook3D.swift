import SceneKit
import UIKit

/// Soft HT SoftHelmetHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDRBlooms(on: root)
        addIDRStems(on: root)
        addIDRLeaves(on: root)
        addIDRBees(on: root)
        addIDRDew(on: root)
        addIDRGrass(on: root)
        addIDRButterfly(on: root)
        addIDRStone(on: root)
        addIDRSoil(on: root)
        addIDRCloth(on: root)
        addIDRBase(on: root)
        addIDRShadow(on: root)
        polishSoftHelmetHangerMossCrestMaterials(on: root)
    }

    private static func addIDRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDRStems(on root: SCNNode) {
        if root.childNode(withName: "htIDRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDRBees(on root: SCNNode) {
        if root.childNode(withName: "htIDRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDRDew(on root: SCNNode) {
        if root.childNode(withName: "htIDRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDRStone(on root: SCNNode) {
        if root.childNode(withName: "htIDRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDRBase(on root: SCNNode) {
        if root.childNode(withName: "htIDRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
