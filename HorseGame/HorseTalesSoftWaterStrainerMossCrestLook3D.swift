import SceneKit
import UIKit

/// Soft HT SoftWaterStrainerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterStrainerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXLBlooms(on: root)
        addGXLStems(on: root)
        addGXLLeaves(on: root)
        addGXLBees(on: root)
        addGXLDew(on: root)
        addGXLGrass(on: root)
        addGXLButterfly(on: root)
        addGXLStone(on: root)
        addGXLSoil(on: root)
        addGXLCloth(on: root)
        addGXLBase(on: root)
        addGXLShadow(on: root)
        polishSoftWaterStrainerMossCrestMaterials(on: root)
    }

    private static func addGXLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterStrainerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXLStems(on root: SCNNode) {
        if root.childNode(withName: "htGXLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterStrainerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterStrainerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXLBees(on root: SCNNode) {
        if root.childNode(withName: "htGXLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterStrainerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXLDew(on root: SCNNode) {
        if root.childNode(withName: "htGXLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterStrainerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterStrainerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterStrainerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXLStone(on root: SCNNode) {
        if root.childNode(withName: "htGXLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterStrainerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterStrainerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterStrainerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXLBase(on root: SCNNode) {
        if root.childNode(withName: "htGXLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterStrainerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterStrainerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterStrainerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
