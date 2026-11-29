import SceneKit
import UIKit

/// Soft HT SoftSideReinerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideReinerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWZBlooms(on: root)
        addBWZStems(on: root)
        addBWZLeaves(on: root)
        addBWZBees(on: root)
        addBWZDew(on: root)
        addBWZGrass(on: root)
        addBWZButterfly(on: root)
        addBWZStone(on: root)
        addBWZSoil(on: root)
        addBWZCloth(on: root)
        addBWZBase(on: root)
        addBWZShadow(on: root)
        polishSoftSideReinerMossCrestMaterials(on: root)
    }

    private static func addBWZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideReinerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWZStems(on root: SCNNode) {
        if root.childNode(withName: "htBWZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideReinerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideReinerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWZBees(on root: SCNNode) {
        if root.childNode(withName: "htBWZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideReinerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWZDew(on root: SCNNode) {
        if root.childNode(withName: "htBWZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideReinerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideReinerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideReinerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWZStone(on root: SCNNode) {
        if root.childNode(withName: "htBWZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideReinerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideReinerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideReinerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWZBase(on root: SCNNode) {
        if root.childNode(withName: "htBWZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideReinerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideReinerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideReinerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
