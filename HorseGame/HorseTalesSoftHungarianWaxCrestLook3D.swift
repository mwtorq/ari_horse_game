import SceneKit
import UIKit

/// Soft HT SoftHungarianWaxCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHungarianWaxCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHwxBlooms(on: root)
        addHwxStems(on: root)
        addHwxLeaves(on: root)
        addHwxBees(on: root)
        addHwxDew(on: root)
        addHwxGrass(on: root)
        addHwxButterfly(on: root)
        addHwxStone(on: root)
        addHwxSoil(on: root)
        addHwxCloth(on: root)
        addHwxBase(on: root)
        addHwxShadow(on: root)
        polishSoftHungarianWaxCrestMaterials(on: root)
    }

    private static func addHwxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHwxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHungarianWaxCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwxStems(on root: SCNNode) {
        if root.childNode(withName: "htHwxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHungarianWaxCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHwxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHwxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHungarianWaxCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHwxBees(on root: SCNNode) {
        if root.childNode(withName: "htHwxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHungarianWaxCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwxDew(on root: SCNNode) {
        if root.childNode(withName: "htHwxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHungarianWaxCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHwxGrass(on root: SCNNode) {
        if root.childNode(withName: "htHwxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHungarianWaxCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHwxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHwxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHungarianWaxCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwxStone(on root: SCNNode) {
        if root.childNode(withName: "htHwxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHungarianWaxCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHwxSoil(on root: SCNNode) {
        if root.childNode(withName: "htHwxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHungarianWaxCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwxCloth(on root: SCNNode) {
        if root.childNode(withName: "htHwxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHungarianWaxCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwxBase(on root: SCNNode) {
        if root.childNode(withName: "htHwxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHungarianWaxCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwxShadow(on root: SCNNode) {
        if root.childNode(withName: "htHwxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwxShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHungarianWaxCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHungarianWaxCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
