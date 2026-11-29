import SceneKit
import UIKit

/// Soft HT SoftLipDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLPBlooms(on: root)
        addKLPStems(on: root)
        addKLPLeaves(on: root)
        addKLPBees(on: root)
        addKLPDew(on: root)
        addKLPGrass(on: root)
        addKLPButterfly(on: root)
        addKLPStone(on: root)
        addKLPSoil(on: root)
        addKLPCloth(on: root)
        addKLPBase(on: root)
        addKLPShadow(on: root)
        polishSoftLipDryBarnMossCrestMaterials(on: root)
    }

    private static func addKLPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLPStems(on root: SCNNode) {
        if root.childNode(withName: "htKLPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLPBees(on root: SCNNode) {
        if root.childNode(withName: "htKLPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLPDew(on root: SCNNode) {
        if root.childNode(withName: "htKLPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLPStone(on root: SCNNode) {
        if root.childNode(withName: "htKLPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLPBase(on root: SCNNode) {
        if root.childNode(withName: "htKLPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
