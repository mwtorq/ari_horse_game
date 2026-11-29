import SceneKit
import UIKit

/// Soft HT SoftMulberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKHBlooms(on: root)
        addAKHStems(on: root)
        addAKHLeaves(on: root)
        addAKHBees(on: root)
        addAKHDew(on: root)
        addAKHGrass(on: root)
        addAKHButterfly(on: root)
        addAKHStone(on: root)
        addAKHSoil(on: root)
        addAKHCloth(on: root)
        addAKHBase(on: root)
        addAKHShadow(on: root)
        polishSoftMulberryRowMossCrestMaterials(on: root)
    }

    private static func addAKHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKHStems(on root: SCNNode) {
        if root.childNode(withName: "htAKHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKHBees(on root: SCNNode) {
        if root.childNode(withName: "htAKHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKHDew(on root: SCNNode) {
        if root.childNode(withName: "htAKHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKHStone(on root: SCNNode) {
        if root.childNode(withName: "htAKHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKHBase(on root: SCNNode) {
        if root.childNode(withName: "htAKHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
