import SceneKit
import UIKit

/// Soft HT SoftCanopyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanopyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCawBlooms(on: root)
        addCawStems(on: root)
        addCawLeaves(on: root)
        addCawBees(on: root)
        addCawDew(on: root)
        addCawGrass(on: root)
        addCawButterfly(on: root)
        addCawStone(on: root)
        addCawSoil(on: root)
        addCawCloth(on: root)
        addCawBase(on: root)
        addCawShadow(on: root)
        polishSoftCanopyMossCrestMaterials(on: root)
    }

    private static func addCawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanopyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCawStems(on root: SCNNode) {
        if root.childNode(withName: "htCawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanopyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanopyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCawBees(on root: SCNNode) {
        if root.childNode(withName: "htCawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanopyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCawDew(on root: SCNNode) {
        if root.childNode(withName: "htCawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanopyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCawGrass(on root: SCNNode) {
        if root.childNode(withName: "htCawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanopyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanopyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCawStone(on root: SCNNode) {
        if root.childNode(withName: "htCawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanopyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCawSoil(on root: SCNNode) {
        if root.childNode(withName: "htCawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanopyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCawCloth(on root: SCNNode) {
        if root.childNode(withName: "htCawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanopyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCawBase(on root: SCNNode) {
        if root.childNode(withName: "htCawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanopyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCawShadow(on root: SCNNode) {
        if root.childNode(withName: "htCawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCawShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanopyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanopyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
