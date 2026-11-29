import SceneKit
import UIKit

/// Soft HT SoftPitchPipeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPitchPipeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOkuBlooms(on: root)
        addOkuStems(on: root)
        addOkuLeaves(on: root)
        addOkuBees(on: root)
        addOkuDew(on: root)
        addOkuGrass(on: root)
        addOkuButterfly(on: root)
        addOkuStone(on: root)
        addOkuSoil(on: root)
        addOkuCloth(on: root)
        addOkuBase(on: root)
        addOkuShadow(on: root)
        polishSoftPitchPipeMossCrestMaterials(on: root)
    }

    private static func addOkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPitchPipeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkuStems(on root: SCNNode) {
        if root.childNode(withName: "htOkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPitchPipeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPitchPipeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOkuBees(on root: SCNNode) {
        if root.childNode(withName: "htOkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPitchPipeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkuDew(on root: SCNNode) {
        if root.childNode(withName: "htOkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPitchPipeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htOkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPitchPipeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPitchPipeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkuStone(on root: SCNNode) {
        if root.childNode(withName: "htOkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPitchPipeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htOkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPitchPipeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htOkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPitchPipeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkuBase(on root: SCNNode) {
        if root.childNode(withName: "htOkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPitchPipeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htOkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkuShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPitchPipeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPitchPipeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
