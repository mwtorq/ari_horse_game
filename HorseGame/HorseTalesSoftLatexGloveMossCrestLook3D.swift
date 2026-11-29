import SceneKit
import UIKit

/// Soft HT SoftLatexGloveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLatexGloveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLOBlooms(on: root)
        addCLOStems(on: root)
        addCLOLeaves(on: root)
        addCLOBees(on: root)
        addCLODew(on: root)
        addCLOGrass(on: root)
        addCLOButterfly(on: root)
        addCLOStone(on: root)
        addCLOSoil(on: root)
        addCLOCloth(on: root)
        addCLOBase(on: root)
        addCLOShadow(on: root)
        polishSoftLatexGloveMossCrestMaterials(on: root)
    }

    private static func addCLOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLatexGloveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLOStems(on root: SCNNode) {
        if root.childNode(withName: "htCLOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLatexGloveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLatexGloveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLOBees(on root: SCNNode) {
        if root.childNode(withName: "htCLOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLatexGloveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLODew(on root: SCNNode) {
        if root.childNode(withName: "htCLODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLatexGloveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLatexGloveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLatexGloveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLOStone(on root: SCNNode) {
        if root.childNode(withName: "htCLOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLatexGloveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLatexGloveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLatexGloveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLOBase(on root: SCNNode) {
        if root.childNode(withName: "htCLOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLatexGloveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLatexGloveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLatexGloveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
