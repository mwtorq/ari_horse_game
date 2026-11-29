import SceneKit
import UIKit

/// Soft HT SoftIndiangrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIndiangrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIgcBlooms(on: root)
        addIgcStems(on: root)
        addIgcLeaves(on: root)
        addIgcBees(on: root)
        addIgcDew(on: root)
        addIgcGrass(on: root)
        addIgcButterfly(on: root)
        addIgcStone(on: root)
        addIgcSoil(on: root)
        addIgcCloth(on: root)
        addIgcBase(on: root)
        addIgcShadow(on: root)
        polishSoftIndiangrassCrestMaterials(on: root)
    }

    private static func addIgcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIgcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIndiangrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIgcStems(on root: SCNNode) {
        if root.childNode(withName: "htIgcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIndiangrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIgcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIgcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIndiangrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIgcBees(on root: SCNNode) {
        if root.childNode(withName: "htIgcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIndiangrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIgcDew(on root: SCNNode) {
        if root.childNode(withName: "htIgcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIndiangrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIgcGrass(on root: SCNNode) {
        if root.childNode(withName: "htIgcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIndiangrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIgcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIgcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIndiangrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIgcStone(on root: SCNNode) {
        if root.childNode(withName: "htIgcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIndiangrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIgcSoil(on root: SCNNode) {
        if root.childNode(withName: "htIgcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndiangrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIgcCloth(on root: SCNNode) {
        if root.childNode(withName: "htIgcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndiangrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIgcBase(on root: SCNNode) {
        if root.childNode(withName: "htIgcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndiangrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIgcShadow(on root: SCNNode) {
        if root.childNode(withName: "htIgcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndiangrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIndiangrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
