import SceneKit
import UIKit

/// Soft HT SoftGirthBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVPBlooms(on: root)
        addHVPStems(on: root)
        addHVPLeaves(on: root)
        addHVPBees(on: root)
        addHVPDew(on: root)
        addHVPGrass(on: root)
        addHVPButterfly(on: root)
        addHVPStone(on: root)
        addHVPSoil(on: root)
        addHVPCloth(on: root)
        addHVPBase(on: root)
        addHVPShadow(on: root)
        polishSoftGirthBagMossCrestMaterials(on: root)
    }

    private static func addHVPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVPStems(on root: SCNNode) {
        if root.childNode(withName: "htHVPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVPBees(on root: SCNNode) {
        if root.childNode(withName: "htHVPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVPDew(on root: SCNNode) {
        if root.childNode(withName: "htHVPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVPStone(on root: SCNNode) {
        if root.childNode(withName: "htHVPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVPBase(on root: SCNNode) {
        if root.childNode(withName: "htHVPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
