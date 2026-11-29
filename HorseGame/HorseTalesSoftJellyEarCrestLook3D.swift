import SceneKit
import UIKit

/// Soft HT SoftJellyEarCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJellyEarCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMuuBlooms(on: root)
        addMuuStems(on: root)
        addMuuLeaves(on: root)
        addMuuBees(on: root)
        addMuuDew(on: root)
        addMuuGrass(on: root)
        addMuuButterfly(on: root)
        addMuuStone(on: root)
        addMuuSoil(on: root)
        addMuuCloth(on: root)
        addMuuBase(on: root)
        addMuuShadow(on: root)
        polishSoftJellyEarCrestMaterials(on: root)
    }

    private static func addMuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJellyEarCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMuuStems(on root: SCNNode) {
        if root.childNode(withName: "htMuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJellyEarCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJellyEarCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMuuBees(on root: SCNNode) {
        if root.childNode(withName: "htMuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJellyEarCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMuuDew(on root: SCNNode) {
        if root.childNode(withName: "htMuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJellyEarCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htMuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJellyEarCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJellyEarCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMuuStone(on root: SCNNode) {
        if root.childNode(withName: "htMuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJellyEarCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htMuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJellyEarCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htMuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJellyEarCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMuuBase(on root: SCNNode) {
        if root.childNode(withName: "htMuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJellyEarCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htMuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMuuShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJellyEarCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJellyEarCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
