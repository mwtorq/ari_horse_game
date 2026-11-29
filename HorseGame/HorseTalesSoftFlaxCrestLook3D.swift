import SceneKit
import UIKit

/// Soft HT SoftFlaxCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlaxCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFlzBlooms(on: root)
        addFlzStems(on: root)
        addFlzLeaves(on: root)
        addFlzBees(on: root)
        addFlzDew(on: root)
        addFlzGrass(on: root)
        addFlzButterfly(on: root)
        addFlzStone(on: root)
        addFlzSoil(on: root)
        addFlzCloth(on: root)
        addFlzBase(on: root)
        addFlzShadow(on: root)
        polishSoftFlaxCrestMaterials(on: root)
    }

    private static func addFlzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFlzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlaxCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlzStems(on root: SCNNode) {
        if root.childNode(withName: "htFlzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlaxCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFlzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFlzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlaxCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFlzBees(on root: SCNNode) {
        if root.childNode(withName: "htFlzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlaxCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlzDew(on root: SCNNode) {
        if root.childNode(withName: "htFlzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlaxCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFlzGrass(on root: SCNNode) {
        if root.childNode(withName: "htFlzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlaxCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFlzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFlzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlaxCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlzStone(on root: SCNNode) {
        if root.childNode(withName: "htFlzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlaxCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFlzSoil(on root: SCNNode) {
        if root.childNode(withName: "htFlzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlaxCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlzCloth(on root: SCNNode) {
        if root.childNode(withName: "htFlzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlaxCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlzBase(on root: SCNNode) {
        if root.childNode(withName: "htFlzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlaxCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlzShadow(on root: SCNNode) {
        if root.childNode(withName: "htFlzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlzShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlaxCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlaxCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
