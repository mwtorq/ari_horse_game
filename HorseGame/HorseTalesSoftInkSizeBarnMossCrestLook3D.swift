import SceneKit
import UIKit

/// Soft HT SoftInkSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLLBlooms(on: root)
        addJLLStems(on: root)
        addJLLLeaves(on: root)
        addJLLBees(on: root)
        addJLLDew(on: root)
        addJLLGrass(on: root)
        addJLLButterfly(on: root)
        addJLLStone(on: root)
        addJLLSoil(on: root)
        addJLLCloth(on: root)
        addJLLBase(on: root)
        addJLLShadow(on: root)
        polishSoftInkSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJLLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLLStems(on root: SCNNode) {
        if root.childNode(withName: "htJLLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLLBees(on root: SCNNode) {
        if root.childNode(withName: "htJLLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLLDew(on root: SCNNode) {
        if root.childNode(withName: "htJLLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLLStone(on root: SCNNode) {
        if root.childNode(withName: "htJLLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLLBase(on root: SCNNode) {
        if root.childNode(withName: "htJLLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
