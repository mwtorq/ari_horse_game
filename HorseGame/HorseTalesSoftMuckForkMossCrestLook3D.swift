import SceneKit
import UIKit

/// Soft HT SoftMuckForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMuckForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCniBlooms(on: root)
        addCniStems(on: root)
        addCniLeaves(on: root)
        addCniBees(on: root)
        addCniDew(on: root)
        addCniGrass(on: root)
        addCniButterfly(on: root)
        addCniStone(on: root)
        addCniSoil(on: root)
        addCniCloth(on: root)
        addCniBase(on: root)
        addCniShadow(on: root)
        polishSoftMuckForkMossCrestMaterials(on: root)
    }

    private static func addCniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMuckForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCniStems(on root: SCNNode) {
        if root.childNode(withName: "htCniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMuckForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMuckForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCniBees(on root: SCNNode) {
        if root.childNode(withName: "htCniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMuckForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCniDew(on root: SCNNode) {
        if root.childNode(withName: "htCniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMuckForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCniGrass(on root: SCNNode) {
        if root.childNode(withName: "htCniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMuckForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMuckForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCniStone(on root: SCNNode) {
        if root.childNode(withName: "htCniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMuckForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCniSoil(on root: SCNNode) {
        if root.childNode(withName: "htCniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMuckForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCniCloth(on root: SCNNode) {
        if root.childNode(withName: "htCniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMuckForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCniBase(on root: SCNNode) {
        if root.childNode(withName: "htCniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMuckForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCniShadow(on root: SCNNode) {
        if root.childNode(withName: "htCniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCniShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMuckForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMuckForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
