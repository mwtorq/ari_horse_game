import SceneKit
import UIKit

/// Soft HT SoftTieSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILQBlooms(on: root)
        addILQStems(on: root)
        addILQLeaves(on: root)
        addILQBees(on: root)
        addILQDew(on: root)
        addILQGrass(on: root)
        addILQButterfly(on: root)
        addILQStone(on: root)
        addILQSoil(on: root)
        addILQCloth(on: root)
        addILQBase(on: root)
        addILQShadow(on: root)
        polishSoftTieSizeBarnMossCrestMaterials(on: root)
    }

    private static func addILQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILQStems(on root: SCNNode) {
        if root.childNode(withName: "htILQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILQBees(on root: SCNNode) {
        if root.childNode(withName: "htILQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILQDew(on root: SCNNode) {
        if root.childNode(withName: "htILQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILQGrass(on root: SCNNode) {
        if root.childNode(withName: "htILQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILQStone(on root: SCNNode) {
        if root.childNode(withName: "htILQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILQSoil(on root: SCNNode) {
        if root.childNode(withName: "htILQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTieSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILQCloth(on root: SCNNode) {
        if root.childNode(withName: "htILQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTieSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILQBase(on root: SCNNode) {
        if root.childNode(withName: "htILQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTieSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILQShadow(on root: SCNNode) {
        if root.childNode(withName: "htILQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTieSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
