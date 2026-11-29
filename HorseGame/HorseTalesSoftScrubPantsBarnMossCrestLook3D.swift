import SceneKit
import UIKit

/// Soft HT SoftScrubPantsBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrubPantsBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGGBlooms(on: root)
        addGGGStems(on: root)
        addGGGLeaves(on: root)
        addGGGBees(on: root)
        addGGGDew(on: root)
        addGGGGrass(on: root)
        addGGGButterfly(on: root)
        addGGGStone(on: root)
        addGGGSoil(on: root)
        addGGGCloth(on: root)
        addGGGBase(on: root)
        addGGGShadow(on: root)
        polishSoftScrubPantsBarnMossCrestMaterials(on: root)
    }

    private static func addGGGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrubPantsBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGGStems(on root: SCNNode) {
        if root.childNode(withName: "htGGGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrubPantsBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrubPantsBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGGBees(on root: SCNNode) {
        if root.childNode(withName: "htGGGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrubPantsBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGGDew(on root: SCNNode) {
        if root.childNode(withName: "htGGGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrubPantsBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrubPantsBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrubPantsBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGGStone(on root: SCNNode) {
        if root.childNode(withName: "htGGGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrubPantsBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrubPantsBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrubPantsBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGGBase(on root: SCNNode) {
        if root.childNode(withName: "htGGGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrubPantsBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrubPantsBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrubPantsBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
