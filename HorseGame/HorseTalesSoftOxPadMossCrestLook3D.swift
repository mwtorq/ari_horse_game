import SceneKit
import UIKit

/// Soft HT SoftOxPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZHBlooms(on: root)
        addBZHStems(on: root)
        addBZHLeaves(on: root)
        addBZHBees(on: root)
        addBZHDew(on: root)
        addBZHGrass(on: root)
        addBZHButterfly(on: root)
        addBZHStone(on: root)
        addBZHSoil(on: root)
        addBZHCloth(on: root)
        addBZHBase(on: root)
        addBZHShadow(on: root)
        polishSoftOxPadMossCrestMaterials(on: root)
    }

    private static func addBZHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZHStems(on root: SCNNode) {
        if root.childNode(withName: "htBZHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZHBees(on root: SCNNode) {
        if root.childNode(withName: "htBZHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZHDew(on root: SCNNode) {
        if root.childNode(withName: "htBZHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZHStone(on root: SCNNode) {
        if root.childNode(withName: "htBZHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOxPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOxPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZHBase(on root: SCNNode) {
        if root.childNode(withName: "htBZHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOxPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOxPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
