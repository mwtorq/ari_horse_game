import SceneKit
import UIKit

/// Soft HT SoftGlowPlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlowPlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRCBlooms(on: root)
        addCRCStems(on: root)
        addCRCLeaves(on: root)
        addCRCBees(on: root)
        addCRCDew(on: root)
        addCRCGrass(on: root)
        addCRCButterfly(on: root)
        addCRCStone(on: root)
        addCRCSoil(on: root)
        addCRCCloth(on: root)
        addCRCBase(on: root)
        addCRCShadow(on: root)
        polishSoftGlowPlugMossCrestMaterials(on: root)
    }

    private static func addCRCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlowPlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRCStems(on root: SCNNode) {
        if root.childNode(withName: "htCRCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlowPlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlowPlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRCBees(on root: SCNNode) {
        if root.childNode(withName: "htCRCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlowPlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRCDew(on root: SCNNode) {
        if root.childNode(withName: "htCRCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlowPlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlowPlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlowPlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRCStone(on root: SCNNode) {
        if root.childNode(withName: "htCRCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlowPlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlowPlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlowPlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRCBase(on root: SCNNode) {
        if root.childNode(withName: "htCRCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlowPlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlowPlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlowPlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
