import SceneKit
import UIKit

/// Soft HT SoftWaterReliefBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterReliefBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXOBlooms(on: root)
        addGXOStems(on: root)
        addGXOLeaves(on: root)
        addGXOBees(on: root)
        addGXODew(on: root)
        addGXOGrass(on: root)
        addGXOButterfly(on: root)
        addGXOStone(on: root)
        addGXOSoil(on: root)
        addGXOCloth(on: root)
        addGXOBase(on: root)
        addGXOShadow(on: root)
        polishSoftWaterReliefBarnMossCrestMaterials(on: root)
    }

    private static func addGXOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterReliefBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXOStems(on root: SCNNode) {
        if root.childNode(withName: "htGXOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterReliefBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterReliefBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXOBees(on root: SCNNode) {
        if root.childNode(withName: "htGXOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterReliefBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXODew(on root: SCNNode) {
        if root.childNode(withName: "htGXODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterReliefBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterReliefBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterReliefBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXOStone(on root: SCNNode) {
        if root.childNode(withName: "htGXOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterReliefBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterReliefBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterReliefBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXOBase(on root: SCNNode) {
        if root.childNode(withName: "htGXOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterReliefBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterReliefBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterReliefBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
