import SceneKit
import UIKit

/// Soft HT SoftBandSawBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandSawBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDGBlooms(on: root)
        addDDGStems(on: root)
        addDDGLeaves(on: root)
        addDDGBees(on: root)
        addDDGDew(on: root)
        addDDGGrass(on: root)
        addDDGButterfly(on: root)
        addDDGStone(on: root)
        addDDGSoil(on: root)
        addDDGCloth(on: root)
        addDDGBase(on: root)
        addDDGShadow(on: root)
        polishSoftBandSawBladeMossCrestMaterials(on: root)
    }

    private static func addDDGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandSawBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDGStems(on root: SCNNode) {
        if root.childNode(withName: "htDDGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandSawBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandSawBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDGBees(on root: SCNNode) {
        if root.childNode(withName: "htDDGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandSawBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDGDew(on root: SCNNode) {
        if root.childNode(withName: "htDDGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandSawBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandSawBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandSawBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDGStone(on root: SCNNode) {
        if root.childNode(withName: "htDDGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandSawBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandSawBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandSawBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDGBase(on root: SCNNode) {
        if root.childNode(withName: "htDDGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandSawBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandSawBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandSawBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
