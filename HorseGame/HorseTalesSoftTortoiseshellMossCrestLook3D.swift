import SceneKit
import UIKit

/// Soft HT SoftTortoiseshellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTortoiseshellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBnfBlooms(on: root)
        addBnfStems(on: root)
        addBnfLeaves(on: root)
        addBnfBees(on: root)
        addBnfDew(on: root)
        addBnfGrass(on: root)
        addBnfButterfly(on: root)
        addBnfStone(on: root)
        addBnfSoil(on: root)
        addBnfCloth(on: root)
        addBnfBase(on: root)
        addBnfShadow(on: root)
        polishSoftTortoiseshellMossCrestMaterials(on: root)
    }

    private static func addBnfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBnfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTortoiseshellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnfStems(on root: SCNNode) {
        if root.childNode(withName: "htBnfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTortoiseshellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBnfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBnfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTortoiseshellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBnfBees(on root: SCNNode) {
        if root.childNode(withName: "htBnfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTortoiseshellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnfDew(on root: SCNNode) {
        if root.childNode(withName: "htBnfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTortoiseshellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBnfGrass(on root: SCNNode) {
        if root.childNode(withName: "htBnfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTortoiseshellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBnfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBnfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTortoiseshellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnfStone(on root: SCNNode) {
        if root.childNode(withName: "htBnfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTortoiseshellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBnfSoil(on root: SCNNode) {
        if root.childNode(withName: "htBnfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTortoiseshellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnfCloth(on root: SCNNode) {
        if root.childNode(withName: "htBnfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTortoiseshellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnfBase(on root: SCNNode) {
        if root.childNode(withName: "htBnfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTortoiseshellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnfShadow(on root: SCNNode) {
        if root.childNode(withName: "htBnfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnfShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTortoiseshellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTortoiseshellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
