import SceneKit
import UIKit

/// Soft HT SoftInkBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLVBlooms(on: root)
        addJLVStems(on: root)
        addJLVLeaves(on: root)
        addJLVBees(on: root)
        addJLVDew(on: root)
        addJLVGrass(on: root)
        addJLVButterfly(on: root)
        addJLVStone(on: root)
        addJLVSoil(on: root)
        addJLVCloth(on: root)
        addJLVBase(on: root)
        addJLVShadow(on: root)
        polishSoftInkBottleMossCrestMaterials(on: root)
    }

    private static func addJLVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLVStems(on root: SCNNode) {
        if root.childNode(withName: "htJLVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLVBees(on root: SCNNode) {
        if root.childNode(withName: "htJLVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLVDew(on root: SCNNode) {
        if root.childNode(withName: "htJLVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLVStone(on root: SCNNode) {
        if root.childNode(withName: "htJLVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLVBase(on root: SCNNode) {
        if root.childNode(withName: "htJLVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
