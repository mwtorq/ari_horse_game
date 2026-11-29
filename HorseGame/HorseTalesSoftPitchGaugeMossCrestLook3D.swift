import SceneKit
import UIKit

/// Soft HT SoftPitchGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPitchGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZGBlooms(on: root)
        addCZGStems(on: root)
        addCZGLeaves(on: root)
        addCZGBees(on: root)
        addCZGDew(on: root)
        addCZGGrass(on: root)
        addCZGButterfly(on: root)
        addCZGStone(on: root)
        addCZGSoil(on: root)
        addCZGCloth(on: root)
        addCZGBase(on: root)
        addCZGShadow(on: root)
        polishSoftPitchGaugeMossCrestMaterials(on: root)
    }

    private static func addCZGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPitchGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZGStems(on root: SCNNode) {
        if root.childNode(withName: "htCZGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPitchGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPitchGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZGBees(on root: SCNNode) {
        if root.childNode(withName: "htCZGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPitchGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZGDew(on root: SCNNode) {
        if root.childNode(withName: "htCZGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPitchGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPitchGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPitchGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZGStone(on root: SCNNode) {
        if root.childNode(withName: "htCZGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPitchGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPitchGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPitchGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZGBase(on root: SCNNode) {
        if root.childNode(withName: "htCZGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPitchGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPitchGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPitchGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
