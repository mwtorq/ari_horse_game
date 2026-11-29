import SceneKit
import UIKit

/// Soft HT SoftOatBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOatBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSJBlooms(on: root)
        addBSJStems(on: root)
        addBSJLeaves(on: root)
        addBSJBees(on: root)
        addBSJDew(on: root)
        addBSJGrass(on: root)
        addBSJButterfly(on: root)
        addBSJStone(on: root)
        addBSJSoil(on: root)
        addBSJCloth(on: root)
        addBSJBase(on: root)
        addBSJShadow(on: root)
        polishSoftOatBinMossCrestMaterials(on: root)
    }

    private static func addBSJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOatBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSJStems(on root: SCNNode) {
        if root.childNode(withName: "htBSJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOatBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOatBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSJBees(on root: SCNNode) {
        if root.childNode(withName: "htBSJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOatBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSJDew(on root: SCNNode) {
        if root.childNode(withName: "htBSJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOatBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOatBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOatBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSJStone(on root: SCNNode) {
        if root.childNode(withName: "htBSJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOatBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOatBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOatBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSJBase(on root: SCNNode) {
        if root.childNode(withName: "htBSJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOatBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOatBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOatBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
