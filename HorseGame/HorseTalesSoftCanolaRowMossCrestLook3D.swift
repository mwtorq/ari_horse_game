import SceneKit
import UIKit

/// Soft HT SoftCanolaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanolaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFPBlooms(on: root)
        addAFPStems(on: root)
        addAFPLeaves(on: root)
        addAFPBees(on: root)
        addAFPDew(on: root)
        addAFPGrass(on: root)
        addAFPButterfly(on: root)
        addAFPStone(on: root)
        addAFPSoil(on: root)
        addAFPCloth(on: root)
        addAFPBase(on: root)
        addAFPShadow(on: root)
        polishSoftCanolaRowMossCrestMaterials(on: root)
    }

    private static func addAFPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanolaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFPStems(on root: SCNNode) {
        if root.childNode(withName: "htAFPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanolaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanolaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFPBees(on root: SCNNode) {
        if root.childNode(withName: "htAFPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanolaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFPDew(on root: SCNNode) {
        if root.childNode(withName: "htAFPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanolaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanolaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanolaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFPStone(on root: SCNNode) {
        if root.childNode(withName: "htAFPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanolaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanolaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanolaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFPBase(on root: SCNNode) {
        if root.childNode(withName: "htAFPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanolaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanolaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanolaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
