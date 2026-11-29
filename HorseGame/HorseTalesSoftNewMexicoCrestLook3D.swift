import SceneKit
import UIKit

/// Soft HT SoftNewMexicoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNewMexicoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNmxBlooms(on: root)
        addNmxStems(on: root)
        addNmxLeaves(on: root)
        addNmxBees(on: root)
        addNmxDew(on: root)
        addNmxGrass(on: root)
        addNmxButterfly(on: root)
        addNmxStone(on: root)
        addNmxSoil(on: root)
        addNmxCloth(on: root)
        addNmxBase(on: root)
        addNmxShadow(on: root)
        polishSoftNewMexicoCrestMaterials(on: root)
    }

    private static func addNmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNewMexicoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmxStems(on root: SCNNode) {
        if root.childNode(withName: "htNmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNewMexicoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNewMexicoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNmxBees(on root: SCNNode) {
        if root.childNode(withName: "htNmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNewMexicoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmxDew(on root: SCNNode) {
        if root.childNode(withName: "htNmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNewMexicoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htNmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNewMexicoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNewMexicoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmxStone(on root: SCNNode) {
        if root.childNode(withName: "htNmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNewMexicoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htNmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNewMexicoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htNmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNewMexicoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmxBase(on root: SCNNode) {
        if root.childNode(withName: "htNmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNewMexicoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htNmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNewMexicoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNewMexicoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
