import SceneKit
import UIKit

/// Soft HT SoftMarkingKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarkingKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZLBlooms(on: root)
        addCZLStems(on: root)
        addCZLLeaves(on: root)
        addCZLBees(on: root)
        addCZLDew(on: root)
        addCZLGrass(on: root)
        addCZLButterfly(on: root)
        addCZLStone(on: root)
        addCZLSoil(on: root)
        addCZLCloth(on: root)
        addCZLBase(on: root)
        addCZLShadow(on: root)
        polishSoftMarkingKnifeMossCrestMaterials(on: root)
    }

    private static func addCZLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarkingKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZLStems(on root: SCNNode) {
        if root.childNode(withName: "htCZLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarkingKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarkingKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZLBees(on root: SCNNode) {
        if root.childNode(withName: "htCZLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarkingKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZLDew(on root: SCNNode) {
        if root.childNode(withName: "htCZLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarkingKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarkingKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarkingKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZLStone(on root: SCNNode) {
        if root.childNode(withName: "htCZLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarkingKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarkingKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarkingKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZLBase(on root: SCNNode) {
        if root.childNode(withName: "htCZLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarkingKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarkingKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarkingKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
