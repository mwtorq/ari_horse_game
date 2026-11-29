import SceneKit
import UIKit

/// Soft HT SoftSaddleRiggingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleRiggingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPGBlooms(on: root)
        addHPGStems(on: root)
        addHPGLeaves(on: root)
        addHPGBees(on: root)
        addHPGDew(on: root)
        addHPGGrass(on: root)
        addHPGButterfly(on: root)
        addHPGStone(on: root)
        addHPGSoil(on: root)
        addHPGCloth(on: root)
        addHPGBase(on: root)
        addHPGShadow(on: root)
        polishSoftSaddleRiggingMossCrestMaterials(on: root)
    }

    private static func addHPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleRiggingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPGStems(on root: SCNNode) {
        if root.childNode(withName: "htHPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleRiggingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleRiggingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPGBees(on root: SCNNode) {
        if root.childNode(withName: "htHPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleRiggingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPGDew(on root: SCNNode) {
        if root.childNode(withName: "htHPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleRiggingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleRiggingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleRiggingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPGStone(on root: SCNNode) {
        if root.childNode(withName: "htHPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleRiggingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleRiggingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleRiggingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPGBase(on root: SCNNode) {
        if root.childNode(withName: "htHPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleRiggingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleRiggingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleRiggingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
