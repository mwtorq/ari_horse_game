import SceneKit
import UIKit

/// Soft HT SoftFarrierFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNHBlooms(on: root)
        addHNHStems(on: root)
        addHNHLeaves(on: root)
        addHNHBees(on: root)
        addHNHDew(on: root)
        addHNHGrass(on: root)
        addHNHButterfly(on: root)
        addHNHStone(on: root)
        addHNHSoil(on: root)
        addHNHCloth(on: root)
        addHNHBase(on: root)
        addHNHShadow(on: root)
        polishSoftFarrierFileMossCrestMaterials(on: root)
    }

    private static func addHNHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNHStems(on root: SCNNode) {
        if root.childNode(withName: "htHNHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNHBees(on root: SCNNode) {
        if root.childNode(withName: "htHNHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNHDew(on root: SCNNode) {
        if root.childNode(withName: "htHNHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNHStone(on root: SCNNode) {
        if root.childNode(withName: "htHNHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNHBase(on root: SCNNode) {
        if root.childNode(withName: "htHNHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
