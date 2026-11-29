import SceneKit
import UIKit

/// Soft HT SoftWoodSorrelBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodSorrelBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addWxoBlooms(on: root)
        addWxoStems(on: root)
        addWxoLeaves(on: root)
        addWxoBees(on: root)
        addWxoDew(on: root)
        addWxoGrass(on: root)
        addWxoButterfly(on: root)
        addWxoStone(on: root)
        addWxoSoil(on: root)
        addWxoCloth(on: root)
        addWxoBase(on: root)
        addWxoShadow(on: root)
        polishSoftWoodSorrelBloomMaterials(on: root)
    }

    private static func addWxoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWxoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodSorrelBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWxoStems(on root: SCNNode) {
        if root.childNode(withName: "htWxoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodSorrelBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWxoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWxoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodSorrelBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWxoBees(on root: SCNNode) {
        if root.childNode(withName: "htWxoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodSorrelBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWxoDew(on root: SCNNode) {
        if root.childNode(withName: "htWxoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodSorrelBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWxoGrass(on root: SCNNode) {
        if root.childNode(withName: "htWxoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodSorrelBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWxoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWxoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodSorrelBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWxoStone(on root: SCNNode) {
        if root.childNode(withName: "htWxoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodSorrelBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWxoSoil(on root: SCNNode) {
        if root.childNode(withName: "htWxoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodSorrelBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWxoCloth(on root: SCNNode) {
        if root.childNode(withName: "htWxoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodSorrelBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWxoBase(on root: SCNNode) {
        if root.childNode(withName: "htWxoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodSorrelBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWxoShadow(on root: SCNNode) {
        if root.childNode(withName: "htWxoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxoShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodSorrelBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodSorrelBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
