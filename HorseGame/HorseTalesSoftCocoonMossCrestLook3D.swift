import SceneKit
import UIKit

/// Soft HT SoftCocoonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCocoonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSvmBlooms(on: root)
        addSvmStems(on: root)
        addSvmLeaves(on: root)
        addSvmBees(on: root)
        addSvmDew(on: root)
        addSvmGrass(on: root)
        addSvmButterfly(on: root)
        addSvmStone(on: root)
        addSvmSoil(on: root)
        addSvmCloth(on: root)
        addSvmBase(on: root)
        addSvmShadow(on: root)
        polishSoftCocoonMossCrestMaterials(on: root)
    }

    private static func addSvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCocoonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvmStems(on root: SCNNode) {
        if root.childNode(withName: "htSvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCocoonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCocoonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSvmBees(on root: SCNNode) {
        if root.childNode(withName: "htSvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCocoonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvmDew(on root: SCNNode) {
        if root.childNode(withName: "htSvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCocoonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htSvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCocoonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCocoonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvmStone(on root: SCNNode) {
        if root.childNode(withName: "htSvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCocoonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htSvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCocoonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htSvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCocoonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvmBase(on root: SCNNode) {
        if root.childNode(withName: "htSvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCocoonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htSvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvmShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCocoonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCocoonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
