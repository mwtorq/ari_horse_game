import SceneKit
import UIKit

/// Soft HT SoftGrainSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUVBlooms(on: root)
        addGUVStems(on: root)
        addGUVLeaves(on: root)
        addGUVBees(on: root)
        addGUVDew(on: root)
        addGUVGrass(on: root)
        addGUVButterfly(on: root)
        addGUVStone(on: root)
        addGUVSoil(on: root)
        addGUVCloth(on: root)
        addGUVBase(on: root)
        addGUVShadow(on: root)
        polishSoftGrainSignMossCrestMaterials(on: root)
    }

    private static func addGUVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUVStems(on root: SCNNode) {
        if root.childNode(withName: "htGUVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUVBees(on root: SCNNode) {
        if root.childNode(withName: "htGUVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUVDew(on root: SCNNode) {
        if root.childNode(withName: "htGUVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUVStone(on root: SCNNode) {
        if root.childNode(withName: "htGUVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUVBase(on root: SCNNode) {
        if root.childNode(withName: "htGUVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
