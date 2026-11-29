import SceneKit
import UIKit

/// Soft HT SoftPearlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPearlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYyiBlooms(on: root)
        addYyiStems(on: root)
        addYyiLeaves(on: root)
        addYyiBees(on: root)
        addYyiDew(on: root)
        addYyiGrass(on: root)
        addYyiButterfly(on: root)
        addYyiStone(on: root)
        addYyiSoil(on: root)
        addYyiCloth(on: root)
        addYyiBase(on: root)
        addYyiShadow(on: root)
        polishSoftPearlMossCrestMaterials(on: root)
    }

    private static func addYyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPearlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYyiStems(on root: SCNNode) {
        if root.childNode(withName: "htYyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPearlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPearlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYyiBees(on root: SCNNode) {
        if root.childNode(withName: "htYyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPearlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYyiDew(on root: SCNNode) {
        if root.childNode(withName: "htYyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPearlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPearlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPearlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYyiStone(on root: SCNNode) {
        if root.childNode(withName: "htYyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPearlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPearlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPearlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYyiBase(on root: SCNNode) {
        if root.childNode(withName: "htYyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPearlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPearlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPearlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
