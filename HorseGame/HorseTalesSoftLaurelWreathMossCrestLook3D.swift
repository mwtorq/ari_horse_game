import SceneKit
import UIKit

/// Soft HT SoftLaurelWreathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelWreathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJELBlooms(on: root)
        addJELStems(on: root)
        addJELLeaves(on: root)
        addJELBees(on: root)
        addJELDew(on: root)
        addJELGrass(on: root)
        addJELButterfly(on: root)
        addJELStone(on: root)
        addJELSoil(on: root)
        addJELCloth(on: root)
        addJELBase(on: root)
        addJELShadow(on: root)
        polishSoftLaurelWreathMossCrestMaterials(on: root)
    }

    private static func addJELBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJELBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelWreathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJELStems(on root: SCNNode) {
        if root.childNode(withName: "htJELStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelWreathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJELLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJELLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelWreathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJELBees(on root: SCNNode) {
        if root.childNode(withName: "htJELBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelWreathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJELDew(on root: SCNNode) {
        if root.childNode(withName: "htJELDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelWreathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJELGrass(on root: SCNNode) {
        if root.childNode(withName: "htJELGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelWreathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJELButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJELButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelWreathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJELStone(on root: SCNNode) {
        if root.childNode(withName: "htJELStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelWreathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJELSoil(on root: SCNNode) {
        if root.childNode(withName: "htJELSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelWreathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJELCloth(on root: SCNNode) {
        if root.childNode(withName: "htJELCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelWreathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJELBase(on root: SCNNode) {
        if root.childNode(withName: "htJELBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelWreathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJELShadow(on root: SCNNode) {
        if root.childNode(withName: "htJELShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJELShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelWreathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelWreathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
