import SceneKit
import UIKit

/// Soft HT SoftArborArchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArborArchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLsxBlooms(on: root)
        addLsxStems(on: root)
        addLsxLeaves(on: root)
        addLsxBees(on: root)
        addLsxDew(on: root)
        addLsxGrass(on: root)
        addLsxButterfly(on: root)
        addLsxStone(on: root)
        addLsxSoil(on: root)
        addLsxCloth(on: root)
        addLsxBase(on: root)
        addLsxShadow(on: root)
        polishSoftArborArchMossCrestMaterials(on: root)
    }

    private static func addLsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softArborArchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLsxStems(on root: SCNNode) {
        if root.childNode(withName: "htLsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softArborArchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softArborArchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLsxBees(on root: SCNNode) {
        if root.childNode(withName: "htLsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softArborArchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLsxDew(on root: SCNNode) {
        if root.childNode(withName: "htLsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softArborArchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htLsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softArborArchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softArborArchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLsxStone(on root: SCNNode) {
        if root.childNode(withName: "htLsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softArborArchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htLsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArborArchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htLsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArborArchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLsxBase(on root: SCNNode) {
        if root.childNode(withName: "htLsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArborArchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htLsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLsxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArborArchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArborArchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
