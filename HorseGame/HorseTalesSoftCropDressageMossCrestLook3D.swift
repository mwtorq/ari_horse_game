import SceneKit
import UIKit

/// Soft HT SoftCropDressageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropDressageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLGBlooms(on: root)
        addFLGStems(on: root)
        addFLGLeaves(on: root)
        addFLGBees(on: root)
        addFLGDew(on: root)
        addFLGGrass(on: root)
        addFLGButterfly(on: root)
        addFLGStone(on: root)
        addFLGSoil(on: root)
        addFLGCloth(on: root)
        addFLGBase(on: root)
        addFLGShadow(on: root)
        polishSoftCropDressageMossCrestMaterials(on: root)
    }

    private static func addFLGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropDressageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLGStems(on root: SCNNode) {
        if root.childNode(withName: "htFLGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropDressageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropDressageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLGBees(on root: SCNNode) {
        if root.childNode(withName: "htFLGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropDressageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLGDew(on root: SCNNode) {
        if root.childNode(withName: "htFLGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropDressageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropDressageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropDressageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLGStone(on root: SCNNode) {
        if root.childNode(withName: "htFLGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropDressageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropDressageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropDressageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLGBase(on root: SCNNode) {
        if root.childNode(withName: "htFLGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropDressageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropDressageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropDressageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
