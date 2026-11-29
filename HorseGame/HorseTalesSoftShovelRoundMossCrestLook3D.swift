import SceneKit
import UIKit

/// Soft HT SoftShovelRoundMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShovelRoundMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLGBlooms(on: root)
        addDLGStems(on: root)
        addDLGLeaves(on: root)
        addDLGBees(on: root)
        addDLGDew(on: root)
        addDLGGrass(on: root)
        addDLGButterfly(on: root)
        addDLGStone(on: root)
        addDLGSoil(on: root)
        addDLGCloth(on: root)
        addDLGBase(on: root)
        addDLGShadow(on: root)
        polishSoftShovelRoundMossCrestMaterials(on: root)
    }

    private static func addDLGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShovelRoundMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLGStems(on root: SCNNode) {
        if root.childNode(withName: "htDLGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShovelRoundMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShovelRoundMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLGBees(on root: SCNNode) {
        if root.childNode(withName: "htDLGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShovelRoundMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLGDew(on root: SCNNode) {
        if root.childNode(withName: "htDLGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShovelRoundMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShovelRoundMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShovelRoundMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLGStone(on root: SCNNode) {
        if root.childNode(withName: "htDLGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShovelRoundMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShovelRoundMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShovelRoundMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLGBase(on root: SCNNode) {
        if root.childNode(withName: "htDLGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShovelRoundMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShovelRoundMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShovelRoundMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
