import SceneKit
import UIKit

/// Soft HT SoftToeGrabBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToeGrabBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLHBlooms(on: root)
        addGLHStems(on: root)
        addGLHLeaves(on: root)
        addGLHBees(on: root)
        addGLHDew(on: root)
        addGLHGrass(on: root)
        addGLHButterfly(on: root)
        addGLHStone(on: root)
        addGLHSoil(on: root)
        addGLHCloth(on: root)
        addGLHBase(on: root)
        addGLHShadow(on: root)
        polishSoftToeGrabBarnMossCrestMaterials(on: root)
    }

    private static func addGLHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softToeGrabBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLHStems(on root: SCNNode) {
        if root.childNode(withName: "htGLHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softToeGrabBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softToeGrabBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLHBees(on root: SCNNode) {
        if root.childNode(withName: "htGLHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softToeGrabBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLHDew(on root: SCNNode) {
        if root.childNode(withName: "htGLHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softToeGrabBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softToeGrabBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softToeGrabBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLHStone(on root: SCNNode) {
        if root.childNode(withName: "htGLHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softToeGrabBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softToeGrabBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softToeGrabBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLHBase(on root: SCNNode) {
        if root.childNode(withName: "htGLHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softToeGrabBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softToeGrabBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToeGrabBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
