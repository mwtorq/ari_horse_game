import SceneKit
import UIKit

/// Soft HT SoftEddyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEddyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBimBlooms(on: root)
        addBimStems(on: root)
        addBimLeaves(on: root)
        addBimBees(on: root)
        addBimDew(on: root)
        addBimGrass(on: root)
        addBimButterfly(on: root)
        addBimStone(on: root)
        addBimSoil(on: root)
        addBimCloth(on: root)
        addBimBase(on: root)
        addBimShadow(on: root)
        polishSoftEddyMossCrestMaterials(on: root)
    }

    private static func addBimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEddyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBimStems(on root: SCNNode) {
        if root.childNode(withName: "htBimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEddyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEddyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBimBees(on root: SCNNode) {
        if root.childNode(withName: "htBimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEddyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBimDew(on root: SCNNode) {
        if root.childNode(withName: "htBimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEddyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBimGrass(on root: SCNNode) {
        if root.childNode(withName: "htBimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEddyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEddyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBimStone(on root: SCNNode) {
        if root.childNode(withName: "htBimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEddyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBimSoil(on root: SCNNode) {
        if root.childNode(withName: "htBimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEddyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBimCloth(on root: SCNNode) {
        if root.childNode(withName: "htBimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEddyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBimBase(on root: SCNNode) {
        if root.childNode(withName: "htBimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEddyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBimShadow(on root: SCNNode) {
        if root.childNode(withName: "htBimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBimShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEddyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEddyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
