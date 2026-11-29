import SceneKit
import UIKit

/// Soft HT SoftWitchesButterCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWitchesButterCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPuuBlooms(on: root)
        addPuuStems(on: root)
        addPuuLeaves(on: root)
        addPuuBees(on: root)
        addPuuDew(on: root)
        addPuuGrass(on: root)
        addPuuButterfly(on: root)
        addPuuStone(on: root)
        addPuuSoil(on: root)
        addPuuCloth(on: root)
        addPuuBase(on: root)
        addPuuShadow(on: root)
        polishSoftWitchesButterCrestMaterials(on: root)
    }

    private static func addPuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWitchesButterCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPuuStems(on root: SCNNode) {
        if root.childNode(withName: "htPuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWitchesButterCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWitchesButterCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPuuBees(on root: SCNNode) {
        if root.childNode(withName: "htPuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWitchesButterCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPuuDew(on root: SCNNode) {
        if root.childNode(withName: "htPuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWitchesButterCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htPuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWitchesButterCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWitchesButterCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPuuStone(on root: SCNNode) {
        if root.childNode(withName: "htPuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWitchesButterCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htPuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWitchesButterCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htPuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWitchesButterCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPuuBase(on root: SCNNode) {
        if root.childNode(withName: "htPuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWitchesButterCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htPuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPuuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWitchesButterCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWitchesButterCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
