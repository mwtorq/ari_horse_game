import SceneKit
import UIKit

/// Soft HT SoftNativeSulfurMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNativeSulfurMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTyiBlooms(on: root)
        addTyiStems(on: root)
        addTyiLeaves(on: root)
        addTyiBees(on: root)
        addTyiDew(on: root)
        addTyiGrass(on: root)
        addTyiButterfly(on: root)
        addTyiStone(on: root)
        addTyiSoil(on: root)
        addTyiCloth(on: root)
        addTyiBase(on: root)
        addTyiShadow(on: root)
        polishSoftNativeSulfurMossCrestMaterials(on: root)
    }

    private static func addTyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNativeSulfurMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTyiStems(on root: SCNNode) {
        if root.childNode(withName: "htTyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNativeSulfurMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNativeSulfurMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTyiBees(on root: SCNNode) {
        if root.childNode(withName: "htTyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNativeSulfurMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTyiDew(on root: SCNNode) {
        if root.childNode(withName: "htTyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNativeSulfurMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htTyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNativeSulfurMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNativeSulfurMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTyiStone(on root: SCNNode) {
        if root.childNode(withName: "htTyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNativeSulfurMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htTyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNativeSulfurMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htTyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNativeSulfurMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTyiBase(on root: SCNNode) {
        if root.childNode(withName: "htTyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNativeSulfurMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htTyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNativeSulfurMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNativeSulfurMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
