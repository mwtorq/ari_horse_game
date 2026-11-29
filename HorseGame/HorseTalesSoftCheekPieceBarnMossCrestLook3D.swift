import SceneKit
import UIKit

/// Soft HT SoftCheekPieceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheekPieceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKGBlooms(on: root)
        addGKGStems(on: root)
        addGKGLeaves(on: root)
        addGKGBees(on: root)
        addGKGDew(on: root)
        addGKGGrass(on: root)
        addGKGButterfly(on: root)
        addGKGStone(on: root)
        addGKGSoil(on: root)
        addGKGCloth(on: root)
        addGKGBase(on: root)
        addGKGShadow(on: root)
        polishSoftCheekPieceBarnMossCrestMaterials(on: root)
    }

    private static func addGKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheekPieceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKGStems(on root: SCNNode) {
        if root.childNode(withName: "htGKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheekPieceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheekPieceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKGBees(on root: SCNNode) {
        if root.childNode(withName: "htGKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheekPieceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKGDew(on root: SCNNode) {
        if root.childNode(withName: "htGKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheekPieceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheekPieceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheekPieceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKGStone(on root: SCNNode) {
        if root.childNode(withName: "htGKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheekPieceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheekPieceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheekPieceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKGBase(on root: SCNNode) {
        if root.childNode(withName: "htGKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheekPieceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheekPieceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheekPieceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
