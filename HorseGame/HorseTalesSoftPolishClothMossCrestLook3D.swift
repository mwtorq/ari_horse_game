import SceneKit
import UIKit

/// Soft HT SoftPolishClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPolishClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFGBlooms(on: root)
        addBFGStems(on: root)
        addBFGLeaves(on: root)
        addBFGBees(on: root)
        addBFGDew(on: root)
        addBFGGrass(on: root)
        addBFGButterfly(on: root)
        addBFGStone(on: root)
        addBFGSoil(on: root)
        addBFGCloth(on: root)
        addBFGBase(on: root)
        addBFGShadow(on: root)
        polishSoftPolishClothMossCrestMaterials(on: root)
    }

    private static func addBFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPolishClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFGStems(on root: SCNNode) {
        if root.childNode(withName: "htBFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPolishClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPolishClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFGBees(on root: SCNNode) {
        if root.childNode(withName: "htBFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPolishClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFGDew(on root: SCNNode) {
        if root.childNode(withName: "htBFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPolishClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPolishClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPolishClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFGStone(on root: SCNNode) {
        if root.childNode(withName: "htBFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPolishClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPolishClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPolishClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFGBase(on root: SCNNode) {
        if root.childNode(withName: "htBFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPolishClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPolishClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPolishClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
