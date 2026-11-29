import SceneKit
import UIKit

/// Soft HT SoftSquamuloseLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquamuloseLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFewBlooms(on: root)
        addFewStems(on: root)
        addFewLeaves(on: root)
        addFewBees(on: root)
        addFewDew(on: root)
        addFewGrass(on: root)
        addFewButterfly(on: root)
        addFewStone(on: root)
        addFewSoil(on: root)
        addFewCloth(on: root)
        addFewBase(on: root)
        addFewShadow(on: root)
        polishSoftSquamuloseLichenCrestMaterials(on: root)
    }

    private static func addFewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquamuloseLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFewStems(on root: SCNNode) {
        if root.childNode(withName: "htFewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquamuloseLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquamuloseLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFewBees(on root: SCNNode) {
        if root.childNode(withName: "htFewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquamuloseLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFewDew(on root: SCNNode) {
        if root.childNode(withName: "htFewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquamuloseLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFewGrass(on root: SCNNode) {
        if root.childNode(withName: "htFewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquamuloseLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquamuloseLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFewStone(on root: SCNNode) {
        if root.childNode(withName: "htFewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquamuloseLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFewSoil(on root: SCNNode) {
        if root.childNode(withName: "htFewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquamuloseLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFewCloth(on root: SCNNode) {
        if root.childNode(withName: "htFewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquamuloseLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFewBase(on root: SCNNode) {
        if root.childNode(withName: "htFewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquamuloseLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFewShadow(on root: SCNNode) {
        if root.childNode(withName: "htFewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFewShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquamuloseLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquamuloseLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
