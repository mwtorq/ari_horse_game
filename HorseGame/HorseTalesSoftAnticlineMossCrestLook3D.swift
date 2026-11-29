import SceneKit
import UIKit

/// Soft HT SoftAnticlineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnticlineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAyeBlooms(on: root)
        addAyeStems(on: root)
        addAyeLeaves(on: root)
        addAyeBees(on: root)
        addAyeDew(on: root)
        addAyeGrass(on: root)
        addAyeButterfly(on: root)
        addAyeStone(on: root)
        addAyeSoil(on: root)
        addAyeCloth(on: root)
        addAyeBase(on: root)
        addAyeShadow(on: root)
        polishSoftAnticlineMossCrestMaterials(on: root)
    }

    private static func addAyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnticlineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAyeStems(on root: SCNNode) {
        if root.childNode(withName: "htAyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnticlineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnticlineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAyeBees(on root: SCNNode) {
        if root.childNode(withName: "htAyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnticlineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAyeDew(on root: SCNNode) {
        if root.childNode(withName: "htAyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnticlineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htAyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnticlineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnticlineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAyeStone(on root: SCNNode) {
        if root.childNode(withName: "htAyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnticlineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htAyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnticlineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htAyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnticlineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAyeBase(on root: SCNNode) {
        if root.childNode(withName: "htAyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnticlineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htAyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyeShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnticlineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnticlineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
