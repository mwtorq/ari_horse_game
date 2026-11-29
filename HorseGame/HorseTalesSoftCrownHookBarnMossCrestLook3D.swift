import SceneKit
import UIKit

/// Soft HT SoftCrownHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGGBlooms(on: root)
        addJGGStems(on: root)
        addJGGLeaves(on: root)
        addJGGBees(on: root)
        addJGGDew(on: root)
        addJGGGrass(on: root)
        addJGGButterfly(on: root)
        addJGGStone(on: root)
        addJGGSoil(on: root)
        addJGGCloth(on: root)
        addJGGBase(on: root)
        addJGGShadow(on: root)
        polishSoftCrownHookBarnMossCrestMaterials(on: root)
    }

    private static func addJGGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGGStems(on root: SCNNode) {
        if root.childNode(withName: "htJGGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGGBees(on root: SCNNode) {
        if root.childNode(withName: "htJGGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGGDew(on root: SCNNode) {
        if root.childNode(withName: "htJGGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGGStone(on root: SCNNode) {
        if root.childNode(withName: "htJGGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGGBase(on root: SCNNode) {
        if root.childNode(withName: "htJGGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
