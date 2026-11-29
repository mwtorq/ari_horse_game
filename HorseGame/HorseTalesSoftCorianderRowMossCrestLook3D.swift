import SceneKit
import UIKit

/// Soft HT SoftCorianderRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorianderRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFUBlooms(on: root)
        addAFUStems(on: root)
        addAFULeaves(on: root)
        addAFUBees(on: root)
        addAFUDew(on: root)
        addAFUGrass(on: root)
        addAFUButterfly(on: root)
        addAFUStone(on: root)
        addAFUSoil(on: root)
        addAFUCloth(on: root)
        addAFUBase(on: root)
        addAFUShadow(on: root)
        polishSoftCorianderRowMossCrestMaterials(on: root)
    }

    private static func addAFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorianderRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFUStems(on root: SCNNode) {
        if root.childNode(withName: "htAFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorianderRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorianderRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFUBees(on root: SCNNode) {
        if root.childNode(withName: "htAFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorianderRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFUDew(on root: SCNNode) {
        if root.childNode(withName: "htAFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorianderRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorianderRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorianderRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFUStone(on root: SCNNode) {
        if root.childNode(withName: "htAFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorianderRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCorianderRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCorianderRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFUBase(on root: SCNNode) {
        if root.childNode(withName: "htAFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCorianderRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCorianderRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorianderRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
