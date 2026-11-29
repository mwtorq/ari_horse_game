import SceneKit
import UIKit

/// Soft HT SoftMameyRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMameyRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANLBlooms(on: root)
        addANLStems(on: root)
        addANLLeaves(on: root)
        addANLBees(on: root)
        addANLDew(on: root)
        addANLGrass(on: root)
        addANLButterfly(on: root)
        addANLStone(on: root)
        addANLSoil(on: root)
        addANLCloth(on: root)
        addANLBase(on: root)
        addANLShadow(on: root)
        polishSoftMameyRowMossCrestMaterials(on: root)
    }

    private static func addANLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMameyRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANLStems(on root: SCNNode) {
        if root.childNode(withName: "htANLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMameyRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMameyRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANLBees(on root: SCNNode) {
        if root.childNode(withName: "htANLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMameyRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANLDew(on root: SCNNode) {
        if root.childNode(withName: "htANLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMameyRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANLGrass(on root: SCNNode) {
        if root.childNode(withName: "htANLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMameyRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMameyRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANLStone(on root: SCNNode) {
        if root.childNode(withName: "htANLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMameyRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANLSoil(on root: SCNNode) {
        if root.childNode(withName: "htANLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMameyRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANLCloth(on root: SCNNode) {
        if root.childNode(withName: "htANLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMameyRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANLBase(on root: SCNNode) {
        if root.childNode(withName: "htANLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMameyRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANLShadow(on root: SCNNode) {
        if root.childNode(withName: "htANLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMameyRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMameyRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
