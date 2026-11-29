import SceneKit
import UIKit

/// Soft HT SoftMedalHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQGBlooms(on: root)
        addIQGStems(on: root)
        addIQGLeaves(on: root)
        addIQGBees(on: root)
        addIQGDew(on: root)
        addIQGGrass(on: root)
        addIQGButterfly(on: root)
        addIQGStone(on: root)
        addIQGSoil(on: root)
        addIQGCloth(on: root)
        addIQGBase(on: root)
        addIQGShadow(on: root)
        polishSoftMedalHookBarnMossCrestMaterials(on: root)
    }

    private static func addIQGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQGStems(on root: SCNNode) {
        if root.childNode(withName: "htIQGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQGBees(on root: SCNNode) {
        if root.childNode(withName: "htIQGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQGDew(on root: SCNNode) {
        if root.childNode(withName: "htIQGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQGStone(on root: SCNNode) {
        if root.childNode(withName: "htIQGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedalHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedalHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQGBase(on root: SCNNode) {
        if root.childNode(withName: "htIQGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedalHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedalHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
