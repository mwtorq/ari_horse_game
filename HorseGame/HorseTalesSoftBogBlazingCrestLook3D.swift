import SceneKit
import UIKit

/// Soft HT SoftBogBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBogBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBgcBlooms(on: root)
        addBgcStems(on: root)
        addBgcLeaves(on: root)
        addBgcBees(on: root)
        addBgcDew(on: root)
        addBgcGrass(on: root)
        addBgcButterfly(on: root)
        addBgcStone(on: root)
        addBgcSoil(on: root)
        addBgcCloth(on: root)
        addBgcBase(on: root)
        addBgcShadow(on: root)
        polishSoftBogBlazingCrestMaterials(on: root)
    }

    private static func addBgcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBgcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBogBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBgcStems(on root: SCNNode) {
        if root.childNode(withName: "htBgcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBogBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBgcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBgcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBogBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBgcBees(on root: SCNNode) {
        if root.childNode(withName: "htBgcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBogBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBgcDew(on root: SCNNode) {
        if root.childNode(withName: "htBgcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBogBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBgcGrass(on root: SCNNode) {
        if root.childNode(withName: "htBgcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBogBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBgcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBgcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBogBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBgcStone(on root: SCNNode) {
        if root.childNode(withName: "htBgcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBogBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBgcSoil(on root: SCNNode) {
        if root.childNode(withName: "htBgcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBogBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBgcCloth(on root: SCNNode) {
        if root.childNode(withName: "htBgcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBogBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBgcBase(on root: SCNNode) {
        if root.childNode(withName: "htBgcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBogBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBgcShadow(on root: SCNNode) {
        if root.childNode(withName: "htBgcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBogBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBogBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
