import SceneKit
import UIKit

/// Soft HT SoftLeatherGlovesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeatherGlovesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXVBlooms(on: root)
        addCXVStems(on: root)
        addCXVLeaves(on: root)
        addCXVBees(on: root)
        addCXVDew(on: root)
        addCXVGrass(on: root)
        addCXVButterfly(on: root)
        addCXVStone(on: root)
        addCXVSoil(on: root)
        addCXVCloth(on: root)
        addCXVBase(on: root)
        addCXVShadow(on: root)
        polishSoftLeatherGlovesMossCrestMaterials(on: root)
    }

    private static func addCXVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeatherGlovesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXVStems(on root: SCNNode) {
        if root.childNode(withName: "htCXVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeatherGlovesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeatherGlovesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXVBees(on root: SCNNode) {
        if root.childNode(withName: "htCXVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeatherGlovesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXVDew(on root: SCNNode) {
        if root.childNode(withName: "htCXVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeatherGlovesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeatherGlovesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeatherGlovesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXVStone(on root: SCNNode) {
        if root.childNode(withName: "htCXVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeatherGlovesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeatherGlovesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeatherGlovesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXVBase(on root: SCNNode) {
        if root.childNode(withName: "htCXVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeatherGlovesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeatherGlovesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeatherGlovesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
