import SceneKit
import UIKit

/// Soft HT SoftGrainScaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainScaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUGBlooms(on: root)
        addGUGStems(on: root)
        addGUGLeaves(on: root)
        addGUGBees(on: root)
        addGUGDew(on: root)
        addGUGGrass(on: root)
        addGUGButterfly(on: root)
        addGUGStone(on: root)
        addGUGSoil(on: root)
        addGUGCloth(on: root)
        addGUGBase(on: root)
        addGUGShadow(on: root)
        polishSoftGrainScaleMossCrestMaterials(on: root)
    }

    private static func addGUGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainScaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUGStems(on root: SCNNode) {
        if root.childNode(withName: "htGUGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainScaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainScaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUGBees(on root: SCNNode) {
        if root.childNode(withName: "htGUGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainScaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUGDew(on root: SCNNode) {
        if root.childNode(withName: "htGUGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainScaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainScaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainScaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUGStone(on root: SCNNode) {
        if root.childNode(withName: "htGUGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainScaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainScaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainScaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUGBase(on root: SCNNode) {
        if root.childNode(withName: "htGUGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainScaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainScaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainScaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
