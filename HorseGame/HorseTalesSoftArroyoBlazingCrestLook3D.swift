import SceneKit
import UIKit

/// Soft HT SoftArroyoBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArroyoBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAryBlooms(on: root)
        addAryStems(on: root)
        addAryLeaves(on: root)
        addAryBees(on: root)
        addAryDew(on: root)
        addAryGrass(on: root)
        addAryButterfly(on: root)
        addAryStone(on: root)
        addArySoil(on: root)
        addAryCloth(on: root)
        addAryBase(on: root)
        addAryShadow(on: root)
        polishSoftArroyoBlazingCrestMaterials(on: root)
    }

    private static func addAryBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAryBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softArroyoBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAryStems(on root: SCNNode) {
        if root.childNode(withName: "htAryStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softArroyoBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAryLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAryLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softArroyoBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAryBees(on root: SCNNode) {
        if root.childNode(withName: "htAryBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softArroyoBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAryDew(on root: SCNNode) {
        if root.childNode(withName: "htAryDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softArroyoBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAryGrass(on root: SCNNode) {
        if root.childNode(withName: "htAryGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softArroyoBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAryButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAryButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softArroyoBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAryStone(on root: SCNNode) {
        if root.childNode(withName: "htAryStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softArroyoBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArySoil(on root: SCNNode) {
        if root.childNode(withName: "htArySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArySoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArroyoBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAryCloth(on root: SCNNode) {
        if root.childNode(withName: "htAryCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArroyoBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAryBase(on root: SCNNode) {
        if root.childNode(withName: "htAryBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArroyoBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAryShadow(on root: SCNNode) {
        if root.childNode(withName: "htAryShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAryShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArroyoBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArroyoBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
