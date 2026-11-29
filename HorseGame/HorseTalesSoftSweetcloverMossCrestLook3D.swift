import SceneKit
import UIKit

/// Soft HT SoftSweetcloverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweetcloverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCkzBlooms(on: root)
        addCkzStems(on: root)
        addCkzLeaves(on: root)
        addCkzBees(on: root)
        addCkzDew(on: root)
        addCkzGrass(on: root)
        addCkzButterfly(on: root)
        addCkzStone(on: root)
        addCkzSoil(on: root)
        addCkzCloth(on: root)
        addCkzBase(on: root)
        addCkzShadow(on: root)
        polishSoftSweetcloverMossCrestMaterials(on: root)
    }

    private static func addCkzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCkzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweetcloverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkzStems(on root: SCNNode) {
        if root.childNode(withName: "htCkzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweetcloverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCkzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweetcloverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCkzBees(on root: SCNNode) {
        if root.childNode(withName: "htCkzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweetcloverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkzDew(on root: SCNNode) {
        if root.childNode(withName: "htCkzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweetcloverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCkzGrass(on root: SCNNode) {
        if root.childNode(withName: "htCkzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweetcloverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCkzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCkzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweetcloverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkzStone(on root: SCNNode) {
        if root.childNode(withName: "htCkzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweetcloverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkzSoil(on root: SCNNode) {
        if root.childNode(withName: "htCkzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSweetcloverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkzCloth(on root: SCNNode) {
        if root.childNode(withName: "htCkzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSweetcloverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkzBase(on root: SCNNode) {
        if root.childNode(withName: "htCkzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSweetcloverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkzShadow(on root: SCNNode) {
        if root.childNode(withName: "htCkzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkzShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSweetcloverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweetcloverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
