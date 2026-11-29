import SceneKit
import UIKit

/// Soft HT SoftRootChopperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRootChopperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSPBlooms(on: root)
        addBSPStems(on: root)
        addBSPLeaves(on: root)
        addBSPBees(on: root)
        addBSPDew(on: root)
        addBSPGrass(on: root)
        addBSPButterfly(on: root)
        addBSPStone(on: root)
        addBSPSoil(on: root)
        addBSPCloth(on: root)
        addBSPBase(on: root)
        addBSPShadow(on: root)
        polishSoftRootChopperMossCrestMaterials(on: root)
    }

    private static func addBSPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRootChopperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSPStems(on root: SCNNode) {
        if root.childNode(withName: "htBSPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRootChopperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRootChopperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSPBees(on root: SCNNode) {
        if root.childNode(withName: "htBSPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRootChopperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSPDew(on root: SCNNode) {
        if root.childNode(withName: "htBSPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRootChopperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRootChopperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRootChopperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSPStone(on root: SCNNode) {
        if root.childNode(withName: "htBSPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRootChopperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRootChopperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRootChopperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSPBase(on root: SCNNode) {
        if root.childNode(withName: "htBSPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRootChopperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRootChopperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRootChopperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
