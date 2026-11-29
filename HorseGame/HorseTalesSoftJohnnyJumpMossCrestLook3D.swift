import SceneKit
import UIKit

/// Soft HT SoftJohnnyJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJohnnyJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBteBlooms(on: root)
        addBteStems(on: root)
        addBteLeaves(on: root)
        addBteBees(on: root)
        addBteDew(on: root)
        addBteGrass(on: root)
        addBteButterfly(on: root)
        addBteStone(on: root)
        addBteSoil(on: root)
        addBteCloth(on: root)
        addBteBase(on: root)
        addBteShadow(on: root)
        polishSoftJohnnyJumpMossCrestMaterials(on: root)
    }

    private static func addBteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJohnnyJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBteStems(on root: SCNNode) {
        if root.childNode(withName: "htBteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJohnnyJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJohnnyJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBteBees(on root: SCNNode) {
        if root.childNode(withName: "htBteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJohnnyJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBteDew(on root: SCNNode) {
        if root.childNode(withName: "htBteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJohnnyJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBteGrass(on root: SCNNode) {
        if root.childNode(withName: "htBteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJohnnyJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJohnnyJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBteStone(on root: SCNNode) {
        if root.childNode(withName: "htBteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJohnnyJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBteSoil(on root: SCNNode) {
        if root.childNode(withName: "htBteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJohnnyJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBteCloth(on root: SCNNode) {
        if root.childNode(withName: "htBteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJohnnyJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBteBase(on root: SCNNode) {
        if root.childNode(withName: "htBteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJohnnyJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBteShadow(on root: SCNNode) {
        if root.childNode(withName: "htBteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBteShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJohnnyJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJohnnyJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
