import SceneKit
import UIKit

/// Soft HT SoftGradeRodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGradeRodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZVBlooms(on: root)
        addCZVStems(on: root)
        addCZVLeaves(on: root)
        addCZVBees(on: root)
        addCZVDew(on: root)
        addCZVGrass(on: root)
        addCZVButterfly(on: root)
        addCZVStone(on: root)
        addCZVSoil(on: root)
        addCZVCloth(on: root)
        addCZVBase(on: root)
        addCZVShadow(on: root)
        polishSoftGradeRodMossCrestMaterials(on: root)
    }

    private static func addCZVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGradeRodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZVStems(on root: SCNNode) {
        if root.childNode(withName: "htCZVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGradeRodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGradeRodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZVBees(on root: SCNNode) {
        if root.childNode(withName: "htCZVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGradeRodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZVDew(on root: SCNNode) {
        if root.childNode(withName: "htCZVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGradeRodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGradeRodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGradeRodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZVStone(on root: SCNNode) {
        if root.childNode(withName: "htCZVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGradeRodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGradeRodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGradeRodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZVBase(on root: SCNNode) {
        if root.childNode(withName: "htCZVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGradeRodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGradeRodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGradeRodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
