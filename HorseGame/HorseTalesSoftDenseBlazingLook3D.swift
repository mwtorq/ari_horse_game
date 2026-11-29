import SceneKit
import UIKit

/// Soft HT SoftDenseBlazing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDenseBlazingLook3D {

    static func applyAll(on root: SCNNode) {
        addDnbBlooms(on: root)
        addDnbStems(on: root)
        addDnbLeaves(on: root)
        addDnbBees(on: root)
        addDnbDew(on: root)
        addDnbGrass(on: root)
        addDnbButterfly(on: root)
        addDnbStone(on: root)
        addDnbSoil(on: root)
        addDnbCloth(on: root)
        addDnbBase(on: root)
        addDnbShadow(on: root)
        polishSoftDenseBlazingMaterials(on: root)
    }

    private static func addDnbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDnbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDenseBlazingBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnbStems(on root: SCNNode) {
        if root.childNode(withName: "htDnbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDenseBlazingStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDnbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDnbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDenseBlazingLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDnbBees(on root: SCNNode) {
        if root.childNode(withName: "htDnbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDenseBlazingBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnbDew(on root: SCNNode) {
        if root.childNode(withName: "htDnbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDenseBlazingDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDnbGrass(on root: SCNNode) {
        if root.childNode(withName: "htDnbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDenseBlazingGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDnbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDnbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDenseBlazingButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnbStone(on root: SCNNode) {
        if root.childNode(withName: "htDnbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDenseBlazingStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDnbSoil(on root: SCNNode) {
        if root.childNode(withName: "htDnbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDenseBlazingSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnbCloth(on root: SCNNode) {
        if root.childNode(withName: "htDnbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDenseBlazingCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnbBase(on root: SCNNode) {
        if root.childNode(withName: "htDnbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDenseBlazingBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnbShadow(on root: SCNNode) {
        if root.childNode(withName: "htDnbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDenseBlazingShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDenseBlazingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
