import SceneKit
import UIKit

/// Soft HT SoftRacingPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRacingPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFVBlooms(on: root)
        addCFVStems(on: root)
        addCFVLeaves(on: root)
        addCFVBees(on: root)
        addCFVDew(on: root)
        addCFVGrass(on: root)
        addCFVButterfly(on: root)
        addCFVStone(on: root)
        addCFVSoil(on: root)
        addCFVCloth(on: root)
        addCFVBase(on: root)
        addCFVShadow(on: root)
        polishSoftRacingPlateMossCrestMaterials(on: root)
    }

    private static func addCFVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRacingPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFVStems(on root: SCNNode) {
        if root.childNode(withName: "htCFVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRacingPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRacingPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFVBees(on root: SCNNode) {
        if root.childNode(withName: "htCFVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRacingPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFVDew(on root: SCNNode) {
        if root.childNode(withName: "htCFVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRacingPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRacingPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRacingPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFVStone(on root: SCNNode) {
        if root.childNode(withName: "htCFVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRacingPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRacingPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRacingPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFVBase(on root: SCNNode) {
        if root.childNode(withName: "htCFVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRacingPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRacingPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRacingPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
