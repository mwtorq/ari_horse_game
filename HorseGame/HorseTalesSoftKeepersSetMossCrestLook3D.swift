import SceneKit
import UIKit

/// Soft HT SoftKeepersSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKeepersSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUVBlooms(on: root)
        addBUVStems(on: root)
        addBUVLeaves(on: root)
        addBUVBees(on: root)
        addBUVDew(on: root)
        addBUVGrass(on: root)
        addBUVButterfly(on: root)
        addBUVStone(on: root)
        addBUVSoil(on: root)
        addBUVCloth(on: root)
        addBUVBase(on: root)
        addBUVShadow(on: root)
        polishSoftKeepersSetMossCrestMaterials(on: root)
    }

    private static func addBUVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKeepersSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUVStems(on root: SCNNode) {
        if root.childNode(withName: "htBUVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKeepersSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKeepersSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUVBees(on root: SCNNode) {
        if root.childNode(withName: "htBUVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKeepersSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUVDew(on root: SCNNode) {
        if root.childNode(withName: "htBUVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKeepersSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKeepersSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKeepersSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUVStone(on root: SCNNode) {
        if root.childNode(withName: "htBUVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKeepersSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeepersSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeepersSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUVBase(on root: SCNNode) {
        if root.childNode(withName: "htBUVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeepersSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeepersSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKeepersSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
