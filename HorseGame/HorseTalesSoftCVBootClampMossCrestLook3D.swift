import SceneKit
import UIKit

/// Soft HT SoftCVBootClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCVBootClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESYBlooms(on: root)
        addESYStems(on: root)
        addESYLeaves(on: root)
        addESYBees(on: root)
        addESYDew(on: root)
        addESYGrass(on: root)
        addESYButterfly(on: root)
        addESYStone(on: root)
        addESYSoil(on: root)
        addESYCloth(on: root)
        addESYBase(on: root)
        addESYShadow(on: root)
        polishSoftCVBootClampMossCrestMaterials(on: root)
    }

    private static func addESYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCVBootClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESYStems(on root: SCNNode) {
        if root.childNode(withName: "htESYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCVBootClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCVBootClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESYBees(on root: SCNNode) {
        if root.childNode(withName: "htESYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCVBootClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESYDew(on root: SCNNode) {
        if root.childNode(withName: "htESYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCVBootClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESYGrass(on root: SCNNode) {
        if root.childNode(withName: "htESYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCVBootClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCVBootClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESYStone(on root: SCNNode) {
        if root.childNode(withName: "htESYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCVBootClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESYSoil(on root: SCNNode) {
        if root.childNode(withName: "htESYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCVBootClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESYCloth(on root: SCNNode) {
        if root.childNode(withName: "htESYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCVBootClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESYBase(on root: SCNNode) {
        if root.childNode(withName: "htESYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCVBootClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESYShadow(on root: SCNNode) {
        if root.childNode(withName: "htESYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCVBootClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCVBootClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
