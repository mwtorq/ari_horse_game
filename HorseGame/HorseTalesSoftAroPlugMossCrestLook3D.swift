import SceneKit
import UIKit

/// Soft HT SoftAroPlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAroPlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENLBlooms(on: root)
        addENLStems(on: root)
        addENLLeaves(on: root)
        addENLBees(on: root)
        addENLDew(on: root)
        addENLGrass(on: root)
        addENLButterfly(on: root)
        addENLStone(on: root)
        addENLSoil(on: root)
        addENLCloth(on: root)
        addENLBase(on: root)
        addENLShadow(on: root)
        polishSoftAroPlugMossCrestMaterials(on: root)
    }

    private static func addENLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAroPlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENLStems(on root: SCNNode) {
        if root.childNode(withName: "htENLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAroPlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAroPlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENLBees(on root: SCNNode) {
        if root.childNode(withName: "htENLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAroPlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENLDew(on root: SCNNode) {
        if root.childNode(withName: "htENLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAroPlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENLGrass(on root: SCNNode) {
        if root.childNode(withName: "htENLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAroPlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAroPlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENLStone(on root: SCNNode) {
        if root.childNode(withName: "htENLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAroPlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENLSoil(on root: SCNNode) {
        if root.childNode(withName: "htENLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAroPlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENLCloth(on root: SCNNode) {
        if root.childNode(withName: "htENLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAroPlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENLBase(on root: SCNNode) {
        if root.childNode(withName: "htENLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAroPlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENLShadow(on root: SCNNode) {
        if root.childNode(withName: "htENLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAroPlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAroPlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
