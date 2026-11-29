import SceneKit
import UIKit

/// Soft HT SoftSowThistle accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSowThistleLook3D {

    static func applyAll(on root: SCNNode) {
        addSowBlooms(on: root)
        addSowStems(on: root)
        addSowLeaves(on: root)
        addSowBees(on: root)
        addSowDew(on: root)
        addSowGrass(on: root)
        addSowButterfly(on: root)
        addSowStone(on: root)
        addSowSoil(on: root)
        addSowCloth(on: root)
        addSowBase(on: root)
        addSowShadow(on: root)
        polishSoftSowThistleMaterials(on: root)
    }

    private static func addSowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSowThistleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSowStems(on root: SCNNode) {
        if root.childNode(withName: "htSowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSowThistleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSowThistleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSowBees(on root: SCNNode) {
        if root.childNode(withName: "htSowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSowThistleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSowDew(on root: SCNNode) {
        if root.childNode(withName: "htSowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSowThistleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSowGrass(on root: SCNNode) {
        if root.childNode(withName: "htSowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSowThistleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSowThistleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSowStone(on root: SCNNode) {
        if root.childNode(withName: "htSowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSowThistleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSowSoil(on root: SCNNode) {
        if root.childNode(withName: "htSowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSowThistleSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSowCloth(on root: SCNNode) {
        if root.childNode(withName: "htSowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSowThistleCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSowBase(on root: SCNNode) {
        if root.childNode(withName: "htSowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSowThistleBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSowShadow(on root: SCNNode) {
        if root.childNode(withName: "htSowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSowShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSowThistleShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSowThistleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
