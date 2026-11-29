import SceneKit
import UIKit

/// Soft HT SoftCheekPieceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheekPieceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWGBlooms(on: root)
        addAWGStems(on: root)
        addAWGLeaves(on: root)
        addAWGBees(on: root)
        addAWGDew(on: root)
        addAWGGrass(on: root)
        addAWGButterfly(on: root)
        addAWGStone(on: root)
        addAWGSoil(on: root)
        addAWGCloth(on: root)
        addAWGBase(on: root)
        addAWGShadow(on: root)
        polishSoftCheekPieceMossCrestMaterials(on: root)
    }

    private static func addAWGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheekPieceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWGStems(on root: SCNNode) {
        if root.childNode(withName: "htAWGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheekPieceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheekPieceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWGBees(on root: SCNNode) {
        if root.childNode(withName: "htAWGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheekPieceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWGDew(on root: SCNNode) {
        if root.childNode(withName: "htAWGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheekPieceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheekPieceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheekPieceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWGStone(on root: SCNNode) {
        if root.childNode(withName: "htAWGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheekPieceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCheekPieceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCheekPieceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWGBase(on root: SCNNode) {
        if root.childNode(withName: "htAWGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCheekPieceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCheekPieceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheekPieceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
