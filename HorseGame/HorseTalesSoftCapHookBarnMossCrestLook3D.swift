import SceneKit
import UIKit

/// Soft HT SoftCapHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWGBlooms(on: root)
        addJWGStems(on: root)
        addJWGLeaves(on: root)
        addJWGBees(on: root)
        addJWGDew(on: root)
        addJWGGrass(on: root)
        addJWGButterfly(on: root)
        addJWGStone(on: root)
        addJWGSoil(on: root)
        addJWGCloth(on: root)
        addJWGBase(on: root)
        addJWGShadow(on: root)
        polishSoftCapHookBarnMossCrestMaterials(on: root)
    }

    private static func addJWGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWGStems(on root: SCNNode) {
        if root.childNode(withName: "htJWGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWGBees(on root: SCNNode) {
        if root.childNode(withName: "htJWGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWGDew(on root: SCNNode) {
        if root.childNode(withName: "htJWGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWGStone(on root: SCNNode) {
        if root.childNode(withName: "htJWGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWGBase(on root: SCNNode) {
        if root.childNode(withName: "htJWGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
