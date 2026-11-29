import SceneKit
import UIKit

/// Soft HT SoftFoalingTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalingTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCLBlooms(on: root)
        addGCLStems(on: root)
        addGCLLeaves(on: root)
        addGCLBees(on: root)
        addGCLDew(on: root)
        addGCLGrass(on: root)
        addGCLButterfly(on: root)
        addGCLStone(on: root)
        addGCLSoil(on: root)
        addGCLCloth(on: root)
        addGCLBase(on: root)
        addGCLShadow(on: root)
        polishSoftFoalingTowelMossCrestMaterials(on: root)
    }

    private static func addGCLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalingTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCLStems(on root: SCNNode) {
        if root.childNode(withName: "htGCLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalingTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalingTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCLBees(on root: SCNNode) {
        if root.childNode(withName: "htGCLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalingTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCLDew(on root: SCNNode) {
        if root.childNode(withName: "htGCLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalingTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalingTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalingTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCLStone(on root: SCNNode) {
        if root.childNode(withName: "htGCLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalingTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoalingTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoalingTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCLBase(on root: SCNNode) {
        if root.childNode(withName: "htGCLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoalingTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoalingTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalingTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
