import SceneKit
import UIKit

/// Soft HT SoftCrestDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVPBlooms(on: root)
        addJVPStems(on: root)
        addJVPLeaves(on: root)
        addJVPBees(on: root)
        addJVPDew(on: root)
        addJVPGrass(on: root)
        addJVPButterfly(on: root)
        addJVPStone(on: root)
        addJVPSoil(on: root)
        addJVPCloth(on: root)
        addJVPBase(on: root)
        addJVPShadow(on: root)
        polishSoftCrestDryBarnMossCrestMaterials(on: root)
    }

    private static func addJVPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVPStems(on root: SCNNode) {
        if root.childNode(withName: "htJVPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVPBees(on root: SCNNode) {
        if root.childNode(withName: "htJVPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVPDew(on root: SCNNode) {
        if root.childNode(withName: "htJVPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVPStone(on root: SCNNode) {
        if root.childNode(withName: "htJVPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVPBase(on root: SCNNode) {
        if root.childNode(withName: "htJVPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
