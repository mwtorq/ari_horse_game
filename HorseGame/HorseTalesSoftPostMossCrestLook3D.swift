import SceneKit
import UIKit

/// Soft HT SoftPostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbyBlooms(on: root)
        addBbyStems(on: root)
        addBbyLeaves(on: root)
        addBbyBees(on: root)
        addBbyDew(on: root)
        addBbyGrass(on: root)
        addBbyButterfly(on: root)
        addBbyStone(on: root)
        addBbySoil(on: root)
        addBbyCloth(on: root)
        addBbyBase(on: root)
        addBbyShadow(on: root)
        polishSoftPostMossCrestMaterials(on: root)
    }

    private static func addBbyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbyStems(on root: SCNNode) {
        if root.childNode(withName: "htBbyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbyBees(on root: SCNNode) {
        if root.childNode(withName: "htBbyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbyDew(on root: SCNNode) {
        if root.childNode(withName: "htBbyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbyGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbyStone(on root: SCNNode) {
        if root.childNode(withName: "htBbyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbySoil(on root: SCNNode) {
        if root.childNode(withName: "htBbySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbySoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbyCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbyBase(on root: SCNNode) {
        if root.childNode(withName: "htBbyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbyShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbyShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
