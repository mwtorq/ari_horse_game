import SceneKit
import UIKit

/// Soft HT SoftHeathAsterCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeathAsterCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHacBlooms(on: root)
        addHacStems(on: root)
        addHacLeaves(on: root)
        addHacBees(on: root)
        addHacDew(on: root)
        addHacGrass(on: root)
        addHacButterfly(on: root)
        addHacStone(on: root)
        addHacSoil(on: root)
        addHacCloth(on: root)
        addHacBase(on: root)
        addHacShadow(on: root)
        polishSoftHeathAsterCrestMaterials(on: root)
    }

    private static func addHacBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHacBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeathAsterCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHacStems(on root: SCNNode) {
        if root.childNode(withName: "htHacStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeathAsterCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHacLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHacLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeathAsterCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHacBees(on root: SCNNode) {
        if root.childNode(withName: "htHacBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeathAsterCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHacDew(on root: SCNNode) {
        if root.childNode(withName: "htHacDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeathAsterCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHacGrass(on root: SCNNode) {
        if root.childNode(withName: "htHacGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeathAsterCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHacButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHacButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeathAsterCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHacStone(on root: SCNNode) {
        if root.childNode(withName: "htHacStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeathAsterCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHacSoil(on root: SCNNode) {
        if root.childNode(withName: "htHacSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeathAsterCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHacCloth(on root: SCNNode) {
        if root.childNode(withName: "htHacCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeathAsterCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHacBase(on root: SCNNode) {
        if root.childNode(withName: "htHacBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeathAsterCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHacShadow(on root: SCNNode) {
        if root.childNode(withName: "htHacShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHacShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeathAsterCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeathAsterCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
