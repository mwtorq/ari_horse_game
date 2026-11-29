import SceneKit
import UIKit

/// Soft HT SoftSandingBlockPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandingBlockPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPJBlooms(on: root)
        addEPJStems(on: root)
        addEPJLeaves(on: root)
        addEPJBees(on: root)
        addEPJDew(on: root)
        addEPJGrass(on: root)
        addEPJButterfly(on: root)
        addEPJStone(on: root)
        addEPJSoil(on: root)
        addEPJCloth(on: root)
        addEPJBase(on: root)
        addEPJShadow(on: root)
        polishSoftSandingBlockPaintMossCrestMaterials(on: root)
    }

    private static func addEPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandingBlockPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPJStems(on root: SCNNode) {
        if root.childNode(withName: "htEPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandingBlockPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandingBlockPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPJBees(on root: SCNNode) {
        if root.childNode(withName: "htEPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandingBlockPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPJDew(on root: SCNNode) {
        if root.childNode(withName: "htEPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandingBlockPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandingBlockPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandingBlockPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPJStone(on root: SCNNode) {
        if root.childNode(withName: "htEPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandingBlockPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandingBlockPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandingBlockPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPJBase(on root: SCNNode) {
        if root.childNode(withName: "htEPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandingBlockPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandingBlockPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandingBlockPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
