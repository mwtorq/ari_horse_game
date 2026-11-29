import SceneKit
import UIKit

/// Soft HT SoftSzechuanRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSzechuanRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGYBlooms(on: root)
        addAGYStems(on: root)
        addAGYLeaves(on: root)
        addAGYBees(on: root)
        addAGYDew(on: root)
        addAGYGrass(on: root)
        addAGYButterfly(on: root)
        addAGYStone(on: root)
        addAGYSoil(on: root)
        addAGYCloth(on: root)
        addAGYBase(on: root)
        addAGYShadow(on: root)
        polishSoftSzechuanRowMossCrestMaterials(on: root)
    }

    private static func addAGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSzechuanRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGYStems(on root: SCNNode) {
        if root.childNode(withName: "htAGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSzechuanRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSzechuanRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGYBees(on root: SCNNode) {
        if root.childNode(withName: "htAGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSzechuanRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGYDew(on root: SCNNode) {
        if root.childNode(withName: "htAGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSzechuanRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSzechuanRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSzechuanRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGYStone(on root: SCNNode) {
        if root.childNode(withName: "htAGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSzechuanRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSzechuanRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSzechuanRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGYBase(on root: SCNNode) {
        if root.childNode(withName: "htAGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSzechuanRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSzechuanRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSzechuanRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
