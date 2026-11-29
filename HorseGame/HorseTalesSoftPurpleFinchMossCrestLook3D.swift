import SceneKit
import UIKit

/// Soft HT SoftPurpleFinchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurpleFinchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHPBlooms(on: root)
        addBHPStems(on: root)
        addBHPLeaves(on: root)
        addBHPBees(on: root)
        addBHPDew(on: root)
        addBHPGrass(on: root)
        addBHPButterfly(on: root)
        addBHPStone(on: root)
        addBHPSoil(on: root)
        addBHPCloth(on: root)
        addBHPBase(on: root)
        addBHPShadow(on: root)
        polishSoftPurpleFinchMossCrestMaterials(on: root)
    }

    private static func addBHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurpleFinchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHPStems(on root: SCNNode) {
        if root.childNode(withName: "htBHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurpleFinchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurpleFinchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHPBees(on root: SCNNode) {
        if root.childNode(withName: "htBHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurpleFinchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHPDew(on root: SCNNode) {
        if root.childNode(withName: "htBHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurpleFinchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurpleFinchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurpleFinchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHPStone(on root: SCNNode) {
        if root.childNode(withName: "htBHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurpleFinchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleFinchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleFinchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHPBase(on root: SCNNode) {
        if root.childNode(withName: "htBHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleFinchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleFinchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurpleFinchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
