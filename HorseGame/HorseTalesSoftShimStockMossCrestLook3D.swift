import SceneKit
import UIKit

/// Soft HT SoftShimStockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShimStockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGLBlooms(on: root)
        addEGLStems(on: root)
        addEGLLeaves(on: root)
        addEGLBees(on: root)
        addEGLDew(on: root)
        addEGLGrass(on: root)
        addEGLButterfly(on: root)
        addEGLStone(on: root)
        addEGLSoil(on: root)
        addEGLCloth(on: root)
        addEGLBase(on: root)
        addEGLShadow(on: root)
        polishSoftShimStockMossCrestMaterials(on: root)
    }

    private static func addEGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShimStockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGLStems(on root: SCNNode) {
        if root.childNode(withName: "htEGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShimStockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShimStockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGLBees(on root: SCNNode) {
        if root.childNode(withName: "htEGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShimStockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGLDew(on root: SCNNode) {
        if root.childNode(withName: "htEGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShimStockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShimStockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShimStockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGLStone(on root: SCNNode) {
        if root.childNode(withName: "htEGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShimStockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimStockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimStockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGLBase(on root: SCNNode) {
        if root.childNode(withName: "htEGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimStockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimStockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShimStockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
