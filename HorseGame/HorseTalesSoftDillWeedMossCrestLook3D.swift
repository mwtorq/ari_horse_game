import SceneKit
import UIKit

/// Soft HT SoftDillWeedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDillWeedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVfiBlooms(on: root)
        addVfiStems(on: root)
        addVfiLeaves(on: root)
        addVfiBees(on: root)
        addVfiDew(on: root)
        addVfiGrass(on: root)
        addVfiButterfly(on: root)
        addVfiStone(on: root)
        addVfiSoil(on: root)
        addVfiCloth(on: root)
        addVfiBase(on: root)
        addVfiShadow(on: root)
        polishSoftDillWeedMossCrestMaterials(on: root)
    }

    private static func addVfiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVfiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDillWeedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVfiStems(on root: SCNNode) {
        if root.childNode(withName: "htVfiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDillWeedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVfiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVfiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDillWeedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVfiBees(on root: SCNNode) {
        if root.childNode(withName: "htVfiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDillWeedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVfiDew(on root: SCNNode) {
        if root.childNode(withName: "htVfiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDillWeedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVfiGrass(on root: SCNNode) {
        if root.childNode(withName: "htVfiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDillWeedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVfiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVfiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDillWeedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVfiStone(on root: SCNNode) {
        if root.childNode(withName: "htVfiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDillWeedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVfiSoil(on root: SCNNode) {
        if root.childNode(withName: "htVfiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillWeedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVfiCloth(on root: SCNNode) {
        if root.childNode(withName: "htVfiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillWeedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVfiBase(on root: SCNNode) {
        if root.childNode(withName: "htVfiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillWeedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVfiShadow(on root: SCNNode) {
        if root.childNode(withName: "htVfiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillWeedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDillWeedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
