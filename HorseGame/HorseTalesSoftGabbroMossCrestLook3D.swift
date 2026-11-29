import SceneKit
import UIKit

/// Soft HT SoftGabbroMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGabbroMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOwiBlooms(on: root)
        addOwiStems(on: root)
        addOwiLeaves(on: root)
        addOwiBees(on: root)
        addOwiDew(on: root)
        addOwiGrass(on: root)
        addOwiButterfly(on: root)
        addOwiStone(on: root)
        addOwiSoil(on: root)
        addOwiCloth(on: root)
        addOwiBase(on: root)
        addOwiShadow(on: root)
        polishSoftGabbroMossCrestMaterials(on: root)
    }

    private static func addOwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGabbroMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwiStems(on root: SCNNode) {
        if root.childNode(withName: "htOwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGabbroMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGabbroMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOwiBees(on root: SCNNode) {
        if root.childNode(withName: "htOwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGabbroMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwiDew(on root: SCNNode) {
        if root.childNode(withName: "htOwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGabbroMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htOwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGabbroMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGabbroMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwiStone(on root: SCNNode) {
        if root.childNode(withName: "htOwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGabbroMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htOwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGabbroMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htOwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGabbroMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwiBase(on root: SCNNode) {
        if root.childNode(withName: "htOwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGabbroMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htOwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGabbroMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGabbroMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
