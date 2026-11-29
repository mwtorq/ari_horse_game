import SceneKit
import UIKit

/// Soft HT SoftWesternBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWesternBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWbcBlooms(on: root)
        addWbcStems(on: root)
        addWbcLeaves(on: root)
        addWbcBees(on: root)
        addWbcDew(on: root)
        addWbcGrass(on: root)
        addWbcButterfly(on: root)
        addWbcStone(on: root)
        addWbcSoil(on: root)
        addWbcCloth(on: root)
        addWbcBase(on: root)
        addWbcShadow(on: root)
        polishSoftWesternBlazingCrestMaterials(on: root)
    }

    private static func addWbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWesternBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbcStems(on root: SCNNode) {
        if root.childNode(withName: "htWbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWesternBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWesternBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWbcBees(on root: SCNNode) {
        if root.childNode(withName: "htWbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWesternBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbcDew(on root: SCNNode) {
        if root.childNode(withName: "htWbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWesternBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htWbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWesternBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWesternBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbcStone(on root: SCNNode) {
        if root.childNode(withName: "htWbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWesternBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htWbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWesternBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWesternBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbcBase(on root: SCNNode) {
        if root.childNode(withName: "htWbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWesternBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWesternBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWesternBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
