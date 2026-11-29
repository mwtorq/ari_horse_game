import SceneKit
import UIKit

/// Soft HT SoftCastingHobbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCastingHobbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNJBlooms(on: root)
        addCNJStems(on: root)
        addCNJLeaves(on: root)
        addCNJBees(on: root)
        addCNJDew(on: root)
        addCNJGrass(on: root)
        addCNJButterfly(on: root)
        addCNJStone(on: root)
        addCNJSoil(on: root)
        addCNJCloth(on: root)
        addCNJBase(on: root)
        addCNJShadow(on: root)
        polishSoftCastingHobbleMossCrestMaterials(on: root)
    }

    private static func addCNJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCastingHobbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNJStems(on root: SCNNode) {
        if root.childNode(withName: "htCNJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCastingHobbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCastingHobbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNJBees(on root: SCNNode) {
        if root.childNode(withName: "htCNJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCastingHobbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNJDew(on root: SCNNode) {
        if root.childNode(withName: "htCNJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCastingHobbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCastingHobbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCastingHobbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNJStone(on root: SCNNode) {
        if root.childNode(withName: "htCNJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCastingHobbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCastingHobbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCastingHobbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNJBase(on root: SCNNode) {
        if root.childNode(withName: "htCNJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCastingHobbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCastingHobbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCastingHobbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
