import SceneKit
import UIKit

/// Soft HT SoftApronFarrierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftApronFarrierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZHBlooms(on: root)
        addEZHStems(on: root)
        addEZHLeaves(on: root)
        addEZHBees(on: root)
        addEZHDew(on: root)
        addEZHGrass(on: root)
        addEZHButterfly(on: root)
        addEZHStone(on: root)
        addEZHSoil(on: root)
        addEZHCloth(on: root)
        addEZHBase(on: root)
        addEZHShadow(on: root)
        polishSoftApronFarrierMossCrestMaterials(on: root)
    }

    private static func addEZHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softApronFarrierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZHStems(on root: SCNNode) {
        if root.childNode(withName: "htEZHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softApronFarrierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softApronFarrierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZHBees(on root: SCNNode) {
        if root.childNode(withName: "htEZHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softApronFarrierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZHDew(on root: SCNNode) {
        if root.childNode(withName: "htEZHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softApronFarrierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softApronFarrierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softApronFarrierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZHStone(on root: SCNNode) {
        if root.childNode(withName: "htEZHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softApronFarrierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softApronFarrierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softApronFarrierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZHBase(on root: SCNNode) {
        if root.childNode(withName: "htEZHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softApronFarrierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softApronFarrierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftApronFarrierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
