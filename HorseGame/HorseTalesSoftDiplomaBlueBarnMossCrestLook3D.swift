import SceneKit
import UIKit

/// Soft HT SoftDiplomaBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNNBlooms(on: root)
        addJNNStems(on: root)
        addJNNLeaves(on: root)
        addJNNBees(on: root)
        addJNNDew(on: root)
        addJNNGrass(on: root)
        addJNNButterfly(on: root)
        addJNNStone(on: root)
        addJNNSoil(on: root)
        addJNNCloth(on: root)
        addJNNBase(on: root)
        addJNNShadow(on: root)
        polishSoftDiplomaBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJNNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNNStems(on root: SCNNode) {
        if root.childNode(withName: "htJNNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNNBees(on root: SCNNode) {
        if root.childNode(withName: "htJNNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNNDew(on root: SCNNode) {
        if root.childNode(withName: "htJNNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNNStone(on root: SCNNode) {
        if root.childNode(withName: "htJNNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNNBase(on root: SCNNode) {
        if root.childNode(withName: "htJNNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
