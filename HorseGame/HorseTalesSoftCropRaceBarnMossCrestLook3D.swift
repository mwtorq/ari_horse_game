import SceneKit
import UIKit

/// Soft HT SoftCropRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNGBlooms(on: root)
        addGNGStems(on: root)
        addGNGLeaves(on: root)
        addGNGBees(on: root)
        addGNGDew(on: root)
        addGNGGrass(on: root)
        addGNGButterfly(on: root)
        addGNGStone(on: root)
        addGNGSoil(on: root)
        addGNGCloth(on: root)
        addGNGBase(on: root)
        addGNGShadow(on: root)
        polishSoftCropRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGNGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNGStems(on root: SCNNode) {
        if root.childNode(withName: "htGNGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNGBees(on root: SCNNode) {
        if root.childNode(withName: "htGNGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNGDew(on root: SCNNode) {
        if root.childNode(withName: "htGNGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNGStone(on root: SCNNode) {
        if root.childNode(withName: "htGNGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNGBase(on root: SCNNode) {
        if root.childNode(withName: "htGNGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
