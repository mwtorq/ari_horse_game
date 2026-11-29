import SceneKit
import UIKit

/// Soft HT SoftJacketSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJGBlooms(on: root)
        addIJGStems(on: root)
        addIJGLeaves(on: root)
        addIJGBees(on: root)
        addIJGDew(on: root)
        addIJGGrass(on: root)
        addIJGButterfly(on: root)
        addIJGStone(on: root)
        addIJGSoil(on: root)
        addIJGCloth(on: root)
        addIJGBase(on: root)
        addIJGShadow(on: root)
        polishSoftJacketSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIJGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJGStems(on root: SCNNode) {
        if root.childNode(withName: "htIJGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJGBees(on root: SCNNode) {
        if root.childNode(withName: "htIJGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJGDew(on root: SCNNode) {
        if root.childNode(withName: "htIJGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJGStone(on root: SCNNode) {
        if root.childNode(withName: "htIJGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJGBase(on root: SCNNode) {
        if root.childNode(withName: "htIJGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
