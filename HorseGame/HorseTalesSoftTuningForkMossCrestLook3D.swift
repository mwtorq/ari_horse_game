import SceneKit
import UIKit

/// Soft HT SoftTuningForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTuningForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQkuBlooms(on: root)
        addQkuStems(on: root)
        addQkuLeaves(on: root)
        addQkuBees(on: root)
        addQkuDew(on: root)
        addQkuGrass(on: root)
        addQkuButterfly(on: root)
        addQkuStone(on: root)
        addQkuSoil(on: root)
        addQkuCloth(on: root)
        addQkuBase(on: root)
        addQkuShadow(on: root)
        polishSoftTuningForkMossCrestMaterials(on: root)
    }

    private static func addQkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTuningForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkuStems(on root: SCNNode) {
        if root.childNode(withName: "htQkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTuningForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTuningForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQkuBees(on root: SCNNode) {
        if root.childNode(withName: "htQkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTuningForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkuDew(on root: SCNNode) {
        if root.childNode(withName: "htQkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTuningForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htQkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTuningForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTuningForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkuStone(on root: SCNNode) {
        if root.childNode(withName: "htQkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTuningForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htQkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTuningForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htQkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTuningForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkuBase(on root: SCNNode) {
        if root.childNode(withName: "htQkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTuningForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htQkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkuShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTuningForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTuningForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
