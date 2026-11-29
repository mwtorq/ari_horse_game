import SceneKit
import UIKit

/// Soft HT SoftScrollingJigMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollingJigMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYGBlooms(on: root)
        addEYGStems(on: root)
        addEYGLeaves(on: root)
        addEYGBees(on: root)
        addEYGDew(on: root)
        addEYGGrass(on: root)
        addEYGButterfly(on: root)
        addEYGStone(on: root)
        addEYGSoil(on: root)
        addEYGCloth(on: root)
        addEYGBase(on: root)
        addEYGShadow(on: root)
        polishSoftScrollingJigMossCrestMaterials(on: root)
    }

    private static func addEYGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollingJigMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYGStems(on root: SCNNode) {
        if root.childNode(withName: "htEYGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollingJigMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollingJigMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYGBees(on root: SCNNode) {
        if root.childNode(withName: "htEYGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollingJigMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYGDew(on root: SCNNode) {
        if root.childNode(withName: "htEYGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollingJigMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollingJigMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollingJigMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYGStone(on root: SCNNode) {
        if root.childNode(withName: "htEYGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollingJigMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollingJigMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollingJigMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYGBase(on root: SCNNode) {
        if root.childNode(withName: "htEYGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollingJigMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollingJigMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollingJigMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
