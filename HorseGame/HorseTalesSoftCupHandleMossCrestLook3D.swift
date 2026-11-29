import SceneKit
import UIKit

/// Soft HT SoftCupHandleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupHandleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDGBlooms(on: root)
        addJDGStems(on: root)
        addJDGLeaves(on: root)
        addJDGBees(on: root)
        addJDGDew(on: root)
        addJDGGrass(on: root)
        addJDGButterfly(on: root)
        addJDGStone(on: root)
        addJDGSoil(on: root)
        addJDGCloth(on: root)
        addJDGBase(on: root)
        addJDGShadow(on: root)
        polishSoftCupHandleMossCrestMaterials(on: root)
    }

    private static func addJDGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupHandleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDGStems(on root: SCNNode) {
        if root.childNode(withName: "htJDGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupHandleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupHandleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDGBees(on root: SCNNode) {
        if root.childNode(withName: "htJDGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupHandleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDGDew(on root: SCNNode) {
        if root.childNode(withName: "htJDGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupHandleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupHandleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupHandleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDGStone(on root: SCNNode) {
        if root.childNode(withName: "htJDGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupHandleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupHandleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupHandleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDGBase(on root: SCNNode) {
        if root.childNode(withName: "htJDGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupHandleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupHandleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupHandleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
