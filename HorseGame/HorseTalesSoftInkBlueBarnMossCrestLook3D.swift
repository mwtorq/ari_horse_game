import SceneKit
import UIKit

/// Soft HT SoftInkBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLBBlooms(on: root)
        addJLBStems(on: root)
        addJLBLeaves(on: root)
        addJLBBees(on: root)
        addJLBDew(on: root)
        addJLBGrass(on: root)
        addJLBButterfly(on: root)
        addJLBStone(on: root)
        addJLBSoil(on: root)
        addJLBCloth(on: root)
        addJLBBase(on: root)
        addJLBShadow(on: root)
        polishSoftInkBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJLBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLBStems(on root: SCNNode) {
        if root.childNode(withName: "htJLBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLBBees(on root: SCNNode) {
        if root.childNode(withName: "htJLBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLBDew(on root: SCNNode) {
        if root.childNode(withName: "htJLBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLBStone(on root: SCNNode) {
        if root.childNode(withName: "htJLBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLBBase(on root: SCNNode) {
        if root.childNode(withName: "htJLBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
