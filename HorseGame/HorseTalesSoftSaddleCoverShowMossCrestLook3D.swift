import SceneKit
import UIKit

/// Soft HT SoftSaddleCoverShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleCoverShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTGBlooms(on: root)
        addFTGStems(on: root)
        addFTGLeaves(on: root)
        addFTGBees(on: root)
        addFTGDew(on: root)
        addFTGGrass(on: root)
        addFTGButterfly(on: root)
        addFTGStone(on: root)
        addFTGSoil(on: root)
        addFTGCloth(on: root)
        addFTGBase(on: root)
        addFTGShadow(on: root)
        polishSoftSaddleCoverShowMossCrestMaterials(on: root)
    }

    private static func addFTGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleCoverShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTGStems(on root: SCNNode) {
        if root.childNode(withName: "htFTGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleCoverShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleCoverShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTGBees(on root: SCNNode) {
        if root.childNode(withName: "htFTGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleCoverShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTGDew(on root: SCNNode) {
        if root.childNode(withName: "htFTGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleCoverShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleCoverShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleCoverShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTGStone(on root: SCNNode) {
        if root.childNode(withName: "htFTGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleCoverShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleCoverShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleCoverShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTGBase(on root: SCNNode) {
        if root.childNode(withName: "htFTGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleCoverShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleCoverShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleCoverShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
