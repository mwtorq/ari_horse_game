import SceneKit
import UIKit

/// Soft HT SoftPeppergrassBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeppergrassBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPgxBlooms(on: root)
        addPgxStems(on: root)
        addPgxLeaves(on: root)
        addPgxBees(on: root)
        addPgxDew(on: root)
        addPgxGrass(on: root)
        addPgxButterfly(on: root)
        addPgxStone(on: root)
        addPgxSoil(on: root)
        addPgxCloth(on: root)
        addPgxBase(on: root)
        addPgxShadow(on: root)
        polishSoftPeppergrassBloomMaterials(on: root)
    }

    private static func addPgxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPgxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeppergrassBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgxStems(on root: SCNNode) {
        if root.childNode(withName: "htPgxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeppergrassBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPgxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeppergrassBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPgxBees(on root: SCNNode) {
        if root.childNode(withName: "htPgxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeppergrassBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgxDew(on root: SCNNode) {
        if root.childNode(withName: "htPgxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeppergrassBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPgxGrass(on root: SCNNode) {
        if root.childNode(withName: "htPgxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeppergrassBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPgxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPgxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeppergrassBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgxStone(on root: SCNNode) {
        if root.childNode(withName: "htPgxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeppergrassBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgxSoil(on root: SCNNode) {
        if root.childNode(withName: "htPgxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeppergrassBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgxCloth(on root: SCNNode) {
        if root.childNode(withName: "htPgxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeppergrassBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgxBase(on root: SCNNode) {
        if root.childNode(withName: "htPgxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeppergrassBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgxShadow(on root: SCNNode) {
        if root.childNode(withName: "htPgxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeppergrassBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeppergrassBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
