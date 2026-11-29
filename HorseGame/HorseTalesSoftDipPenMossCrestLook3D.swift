import SceneKit
import UIKit

/// Soft HT SoftDipPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDipPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYskBlooms(on: root)
        addYskStems(on: root)
        addYskLeaves(on: root)
        addYskBees(on: root)
        addYskDew(on: root)
        addYskGrass(on: root)
        addYskButterfly(on: root)
        addYskStone(on: root)
        addYskSoil(on: root)
        addYskCloth(on: root)
        addYskBase(on: root)
        addYskShadow(on: root)
        polishSoftDipPenMossCrestMaterials(on: root)
    }

    private static func addYskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDipPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYskStems(on root: SCNNode) {
        if root.childNode(withName: "htYskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDipPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDipPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYskBees(on root: SCNNode) {
        if root.childNode(withName: "htYskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDipPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYskDew(on root: SCNNode) {
        if root.childNode(withName: "htYskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDipPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYskGrass(on root: SCNNode) {
        if root.childNode(withName: "htYskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDipPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDipPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYskStone(on root: SCNNode) {
        if root.childNode(withName: "htYskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDipPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYskSoil(on root: SCNNode) {
        if root.childNode(withName: "htYskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDipPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYskCloth(on root: SCNNode) {
        if root.childNode(withName: "htYskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDipPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYskBase(on root: SCNNode) {
        if root.childNode(withName: "htYskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDipPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYskShadow(on root: SCNNode) {
        if root.childNode(withName: "htYskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYskShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDipPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDipPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
