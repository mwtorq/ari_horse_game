import SceneKit
import UIKit

/// Soft HT SoftAdzukiBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAdzukiBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABPBlooms(on: root)
        addABPStems(on: root)
        addABPLeaves(on: root)
        addABPBees(on: root)
        addABPDew(on: root)
        addABPGrass(on: root)
        addABPButterfly(on: root)
        addABPStone(on: root)
        addABPSoil(on: root)
        addABPCloth(on: root)
        addABPBase(on: root)
        addABPShadow(on: root)
        polishSoftAdzukiBeanMossCrestMaterials(on: root)
    }

    private static func addABPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAdzukiBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABPStems(on root: SCNNode) {
        if root.childNode(withName: "htABPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAdzukiBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAdzukiBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABPBees(on root: SCNNode) {
        if root.childNode(withName: "htABPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAdzukiBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABPDew(on root: SCNNode) {
        if root.childNode(withName: "htABPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAdzukiBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABPGrass(on root: SCNNode) {
        if root.childNode(withName: "htABPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAdzukiBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAdzukiBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABPStone(on root: SCNNode) {
        if root.childNode(withName: "htABPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAdzukiBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABPSoil(on root: SCNNode) {
        if root.childNode(withName: "htABPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAdzukiBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABPCloth(on root: SCNNode) {
        if root.childNode(withName: "htABPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAdzukiBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABPBase(on root: SCNNode) {
        if root.childNode(withName: "htABPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAdzukiBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABPShadow(on root: SCNNode) {
        if root.childNode(withName: "htABPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAdzukiBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAdzukiBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
