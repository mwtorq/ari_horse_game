import SceneKit
import UIKit

/// Soft HT SoftSealBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKABlooms(on: root)
        addJKAStems(on: root)
        addJKALeaves(on: root)
        addJKABees(on: root)
        addJKADew(on: root)
        addJKAGrass(on: root)
        addJKAButterfly(on: root)
        addJKAStone(on: root)
        addJKASoil(on: root)
        addJKACloth(on: root)
        addJKABase(on: root)
        addJKAShadow(on: root)
        polishSoftSealBrushMossCrestMaterials(on: root)
    }

    private static func addJKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKAStems(on root: SCNNode) {
        if root.childNode(withName: "htJKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKABees(on root: SCNNode) {
        if root.childNode(withName: "htJKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKADew(on root: SCNNode) {
        if root.childNode(withName: "htJKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKAStone(on root: SCNNode) {
        if root.childNode(withName: "htJKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKASoil(on root: SCNNode) {
        if root.childNode(withName: "htJKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKACloth(on root: SCNNode) {
        if root.childNode(withName: "htJKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKABase(on root: SCNNode) {
        if root.childNode(withName: "htJKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
