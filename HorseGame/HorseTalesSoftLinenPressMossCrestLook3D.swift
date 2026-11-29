import SceneKit
import UIKit

/// Soft HT SoftLinenPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLinenPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSniBlooms(on: root)
        addSniStems(on: root)
        addSniLeaves(on: root)
        addSniBees(on: root)
        addSniDew(on: root)
        addSniGrass(on: root)
        addSniButterfly(on: root)
        addSniStone(on: root)
        addSniSoil(on: root)
        addSniCloth(on: root)
        addSniBase(on: root)
        addSniShadow(on: root)
        polishSoftLinenPressMossCrestMaterials(on: root)
    }

    private static func addSniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLinenPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSniStems(on root: SCNNode) {
        if root.childNode(withName: "htSniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLinenPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLinenPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSniBees(on root: SCNNode) {
        if root.childNode(withName: "htSniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLinenPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSniDew(on root: SCNNode) {
        if root.childNode(withName: "htSniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLinenPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSniGrass(on root: SCNNode) {
        if root.childNode(withName: "htSniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLinenPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLinenPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSniStone(on root: SCNNode) {
        if root.childNode(withName: "htSniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLinenPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSniSoil(on root: SCNNode) {
        if root.childNode(withName: "htSniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLinenPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSniCloth(on root: SCNNode) {
        if root.childNode(withName: "htSniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLinenPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSniBase(on root: SCNNode) {
        if root.childNode(withName: "htSniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLinenPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSniShadow(on root: SCNNode) {
        if root.childNode(withName: "htSniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSniShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLinenPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLinenPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
