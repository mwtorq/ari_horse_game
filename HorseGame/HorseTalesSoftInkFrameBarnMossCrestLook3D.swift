import SceneKit
import UIKit

/// Soft HT SoftInkFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLZBlooms(on: root)
        addJLZStems(on: root)
        addJLZLeaves(on: root)
        addJLZBees(on: root)
        addJLZDew(on: root)
        addJLZGrass(on: root)
        addJLZButterfly(on: root)
        addJLZStone(on: root)
        addJLZSoil(on: root)
        addJLZCloth(on: root)
        addJLZBase(on: root)
        addJLZShadow(on: root)
        polishSoftInkFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJLZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLZStems(on root: SCNNode) {
        if root.childNode(withName: "htJLZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLZBees(on root: SCNNode) {
        if root.childNode(withName: "htJLZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLZDew(on root: SCNNode) {
        if root.childNode(withName: "htJLZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLZStone(on root: SCNNode) {
        if root.childNode(withName: "htJLZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLZBase(on root: SCNNode) {
        if root.childNode(withName: "htJLZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
