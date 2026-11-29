import SceneKit
import UIKit

/// Soft HT SoftMorelCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMorelCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMovBlooms(on: root)
        addMovStems(on: root)
        addMovLeaves(on: root)
        addMovBees(on: root)
        addMovDew(on: root)
        addMovGrass(on: root)
        addMovButterfly(on: root)
        addMovStone(on: root)
        addMovSoil(on: root)
        addMovCloth(on: root)
        addMovBase(on: root)
        addMovShadow(on: root)
        polishSoftMorelCrestMaterials(on: root)
    }

    private static func addMovBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMovBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMorelCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMovStems(on root: SCNNode) {
        if root.childNode(withName: "htMovStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMorelCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMovLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMovLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMorelCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMovBees(on root: SCNNode) {
        if root.childNode(withName: "htMovBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMorelCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMovDew(on root: SCNNode) {
        if root.childNode(withName: "htMovDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMorelCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMovGrass(on root: SCNNode) {
        if root.childNode(withName: "htMovGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMorelCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMovButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMovButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMorelCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMovStone(on root: SCNNode) {
        if root.childNode(withName: "htMovStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMorelCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMovSoil(on root: SCNNode) {
        if root.childNode(withName: "htMovSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorelCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMovCloth(on root: SCNNode) {
        if root.childNode(withName: "htMovCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorelCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMovBase(on root: SCNNode) {
        if root.childNode(withName: "htMovBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorelCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMovShadow(on root: SCNNode) {
        if root.childNode(withName: "htMovShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMovShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorelCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMorelCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
