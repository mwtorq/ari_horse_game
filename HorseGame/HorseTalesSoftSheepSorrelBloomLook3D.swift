import SceneKit
import UIKit

/// Soft HT SoftSheepSorrelBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheepSorrelBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSxoBlooms(on: root)
        addSxoStems(on: root)
        addSxoLeaves(on: root)
        addSxoBees(on: root)
        addSxoDew(on: root)
        addSxoGrass(on: root)
        addSxoButterfly(on: root)
        addSxoStone(on: root)
        addSxoSoil(on: root)
        addSxoCloth(on: root)
        addSxoBase(on: root)
        addSxoShadow(on: root)
        polishSoftSheepSorrelBloomMaterials(on: root)
    }

    private static func addSxoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSxoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheepSorrelBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxoStems(on root: SCNNode) {
        if root.childNode(withName: "htSxoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheepSorrelBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSxoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSxoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheepSorrelBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSxoBees(on root: SCNNode) {
        if root.childNode(withName: "htSxoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheepSorrelBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxoDew(on root: SCNNode) {
        if root.childNode(withName: "htSxoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheepSorrelBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSxoGrass(on root: SCNNode) {
        if root.childNode(withName: "htSxoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheepSorrelBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSxoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSxoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheepSorrelBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxoStone(on root: SCNNode) {
        if root.childNode(withName: "htSxoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheepSorrelBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSxoSoil(on root: SCNNode) {
        if root.childNode(withName: "htSxoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheepSorrelBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxoCloth(on root: SCNNode) {
        if root.childNode(withName: "htSxoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheepSorrelBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxoBase(on root: SCNNode) {
        if root.childNode(withName: "htSxoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheepSorrelBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxoShadow(on root: SCNNode) {
        if root.childNode(withName: "htSxoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxoShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheepSorrelBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheepSorrelBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
