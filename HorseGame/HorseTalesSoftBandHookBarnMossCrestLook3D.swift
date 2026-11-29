import SceneKit
import UIKit

/// Soft HT SoftBandHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMGBlooms(on: root)
        addKMGStems(on: root)
        addKMGLeaves(on: root)
        addKMGBees(on: root)
        addKMGDew(on: root)
        addKMGGrass(on: root)
        addKMGButterfly(on: root)
        addKMGStone(on: root)
        addKMGSoil(on: root)
        addKMGCloth(on: root)
        addKMGBase(on: root)
        addKMGShadow(on: root)
        polishSoftBandHookBarnMossCrestMaterials(on: root)
    }

    private static func addKMGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMGStems(on root: SCNNode) {
        if root.childNode(withName: "htKMGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMGBees(on root: SCNNode) {
        if root.childNode(withName: "htKMGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMGDew(on root: SCNNode) {
        if root.childNode(withName: "htKMGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMGStone(on root: SCNNode) {
        if root.childNode(withName: "htKMGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMGBase(on root: SCNNode) {
        if root.childNode(withName: "htKMGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
