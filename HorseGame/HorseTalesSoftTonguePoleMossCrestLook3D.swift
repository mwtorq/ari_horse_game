import SceneKit
import UIKit

/// Soft HT SoftTonguePoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTonguePoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBGBlooms(on: root)
        addCBGStems(on: root)
        addCBGLeaves(on: root)
        addCBGBees(on: root)
        addCBGDew(on: root)
        addCBGGrass(on: root)
        addCBGButterfly(on: root)
        addCBGStone(on: root)
        addCBGSoil(on: root)
        addCBGCloth(on: root)
        addCBGBase(on: root)
        addCBGShadow(on: root)
        polishSoftTonguePoleMossCrestMaterials(on: root)
    }

    private static func addCBGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTonguePoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBGStems(on root: SCNNode) {
        if root.childNode(withName: "htCBGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTonguePoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTonguePoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBGBees(on root: SCNNode) {
        if root.childNode(withName: "htCBGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTonguePoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBGDew(on root: SCNNode) {
        if root.childNode(withName: "htCBGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTonguePoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTonguePoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTonguePoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBGStone(on root: SCNNode) {
        if root.childNode(withName: "htCBGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTonguePoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTonguePoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTonguePoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBGBase(on root: SCNNode) {
        if root.childNode(withName: "htCBGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTonguePoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTonguePoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTonguePoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
