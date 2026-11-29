import SceneKit
import UIKit

/// Soft HT SoftDeadnettleBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeadnettleBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addDnxBlooms(on: root)
        addDnxStems(on: root)
        addDnxLeaves(on: root)
        addDnxBees(on: root)
        addDnxDew(on: root)
        addDnxGrass(on: root)
        addDnxButterfly(on: root)
        addDnxStone(on: root)
        addDnxSoil(on: root)
        addDnxCloth(on: root)
        addDnxBase(on: root)
        addDnxShadow(on: root)
        polishSoftDeadnettleBloomMaterials(on: root)
    }

    private static func addDnxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDnxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeadnettleBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnxStems(on root: SCNNode) {
        if root.childNode(withName: "htDnxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeadnettleBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDnxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDnxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeadnettleBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDnxBees(on root: SCNNode) {
        if root.childNode(withName: "htDnxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeadnettleBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnxDew(on root: SCNNode) {
        if root.childNode(withName: "htDnxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeadnettleBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDnxGrass(on root: SCNNode) {
        if root.childNode(withName: "htDnxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeadnettleBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDnxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDnxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeadnettleBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnxStone(on root: SCNNode) {
        if root.childNode(withName: "htDnxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeadnettleBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDnxSoil(on root: SCNNode) {
        if root.childNode(withName: "htDnxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeadnettleBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnxCloth(on root: SCNNode) {
        if root.childNode(withName: "htDnxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeadnettleBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnxBase(on root: SCNNode) {
        if root.childNode(withName: "htDnxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeadnettleBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnxShadow(on root: SCNNode) {
        if root.childNode(withName: "htDnxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeadnettleBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeadnettleBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
