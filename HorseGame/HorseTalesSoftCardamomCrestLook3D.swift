import SceneKit
import UIKit

/// Soft HT SoftCardamomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardamomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCrfBlooms(on: root)
        addCrfStems(on: root)
        addCrfLeaves(on: root)
        addCrfBees(on: root)
        addCrfDew(on: root)
        addCrfGrass(on: root)
        addCrfButterfly(on: root)
        addCrfStone(on: root)
        addCrfSoil(on: root)
        addCrfCloth(on: root)
        addCrfBase(on: root)
        addCrfShadow(on: root)
        polishSoftCardamomCrestMaterials(on: root)
    }

    private static func addCrfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardamomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrfStems(on root: SCNNode) {
        if root.childNode(withName: "htCrfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardamomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardamomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrfBees(on root: SCNNode) {
        if root.childNode(withName: "htCrfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardamomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrfDew(on root: SCNNode) {
        if root.childNode(withName: "htCrfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardamomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrfGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardamomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardamomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrfStone(on root: SCNNode) {
        if root.childNode(withName: "htCrfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardamomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrfSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCardamomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrfCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCardamomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrfBase(on root: SCNNode) {
        if root.childNode(withName: "htCrfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCardamomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrfShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrfShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCardamomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardamomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
