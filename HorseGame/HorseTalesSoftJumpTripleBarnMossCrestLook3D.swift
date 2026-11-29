import SceneKit
import UIKit

/// Soft HT SoftJumpTripleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpTripleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEGBlooms(on: root)
        addHEGStems(on: root)
        addHEGLeaves(on: root)
        addHEGBees(on: root)
        addHEGDew(on: root)
        addHEGGrass(on: root)
        addHEGButterfly(on: root)
        addHEGStone(on: root)
        addHEGSoil(on: root)
        addHEGCloth(on: root)
        addHEGBase(on: root)
        addHEGShadow(on: root)
        polishSoftJumpTripleBarnMossCrestMaterials(on: root)
    }

    private static func addHEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpTripleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEGStems(on root: SCNNode) {
        if root.childNode(withName: "htHEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpTripleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpTripleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEGBees(on root: SCNNode) {
        if root.childNode(withName: "htHEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpTripleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEGDew(on root: SCNNode) {
        if root.childNode(withName: "htHEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpTripleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpTripleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpTripleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEGStone(on root: SCNNode) {
        if root.childNode(withName: "htHEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpTripleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpTripleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpTripleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEGBase(on root: SCNNode) {
        if root.childNode(withName: "htHEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpTripleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpTripleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpTripleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
