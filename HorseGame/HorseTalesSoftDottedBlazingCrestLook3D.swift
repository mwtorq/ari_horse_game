import SceneKit
import UIKit

/// Soft HT SoftDottedBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDottedBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDtcBlooms(on: root)
        addDtcStems(on: root)
        addDtcLeaves(on: root)
        addDtcBees(on: root)
        addDtcDew(on: root)
        addDtcGrass(on: root)
        addDtcButterfly(on: root)
        addDtcStone(on: root)
        addDtcSoil(on: root)
        addDtcCloth(on: root)
        addDtcBase(on: root)
        addDtcShadow(on: root)
        polishSoftDottedBlazingCrestMaterials(on: root)
    }

    private static func addDtcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDtcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDottedBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtcStems(on root: SCNNode) {
        if root.childNode(withName: "htDtcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDottedBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDtcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDottedBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDtcBees(on root: SCNNode) {
        if root.childNode(withName: "htDtcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDottedBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtcDew(on root: SCNNode) {
        if root.childNode(withName: "htDtcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDottedBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDtcGrass(on root: SCNNode) {
        if root.childNode(withName: "htDtcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDottedBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDtcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDtcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDottedBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtcStone(on root: SCNNode) {
        if root.childNode(withName: "htDtcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDottedBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtcSoil(on root: SCNNode) {
        if root.childNode(withName: "htDtcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDottedBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtcCloth(on root: SCNNode) {
        if root.childNode(withName: "htDtcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDottedBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtcBase(on root: SCNNode) {
        if root.childNode(withName: "htDtcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDottedBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtcShadow(on root: SCNNode) {
        if root.childNode(withName: "htDtcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDottedBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDottedBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
