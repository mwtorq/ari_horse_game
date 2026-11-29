import SceneKit
import UIKit

/// Soft HT SoftStickyTrapBlueMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStickyTrapBlueMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRGBlooms(on: root)
        addDRGStems(on: root)
        addDRGLeaves(on: root)
        addDRGBees(on: root)
        addDRGDew(on: root)
        addDRGGrass(on: root)
        addDRGButterfly(on: root)
        addDRGStone(on: root)
        addDRGSoil(on: root)
        addDRGCloth(on: root)
        addDRGBase(on: root)
        addDRGShadow(on: root)
        polishSoftStickyTrapBlueMossCrestMaterials(on: root)
    }

    private static func addDRGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStickyTrapBlueMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRGStems(on root: SCNNode) {
        if root.childNode(withName: "htDRGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStickyTrapBlueMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStickyTrapBlueMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRGBees(on root: SCNNode) {
        if root.childNode(withName: "htDRGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStickyTrapBlueMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRGDew(on root: SCNNode) {
        if root.childNode(withName: "htDRGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStickyTrapBlueMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStickyTrapBlueMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStickyTrapBlueMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRGStone(on root: SCNNode) {
        if root.childNode(withName: "htDRGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStickyTrapBlueMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStickyTrapBlueMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStickyTrapBlueMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRGBase(on root: SCNNode) {
        if root.childNode(withName: "htDRGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStickyTrapBlueMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStickyTrapBlueMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStickyTrapBlueMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
