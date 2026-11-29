import SceneKit
import UIKit

/// Soft HT SoftGloveBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEGBlooms(on: root)
        addBEGStems(on: root)
        addBEGLeaves(on: root)
        addBEGBees(on: root)
        addBEGDew(on: root)
        addBEGGrass(on: root)
        addBEGButterfly(on: root)
        addBEGStone(on: root)
        addBEGSoil(on: root)
        addBEGCloth(on: root)
        addBEGBase(on: root)
        addBEGShadow(on: root)
        polishSoftGloveBoxMossCrestMaterials(on: root)
    }

    private static func addBEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEGStems(on root: SCNNode) {
        if root.childNode(withName: "htBEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEGBees(on root: SCNNode) {
        if root.childNode(withName: "htBEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEGDew(on root: SCNNode) {
        if root.childNode(withName: "htBEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEGStone(on root: SCNNode) {
        if root.childNode(withName: "htBEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEGBase(on root: SCNNode) {
        if root.childNode(withName: "htBEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
