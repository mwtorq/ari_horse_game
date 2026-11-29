import SceneKit
import UIKit

/// Soft HT SoftLittleBluestemMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLittleBluestemMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGbxBlooms(on: root)
        addGbxStems(on: root)
        addGbxLeaves(on: root)
        addGbxBees(on: root)
        addGbxDew(on: root)
        addGbxGrass(on: root)
        addGbxButterfly(on: root)
        addGbxStone(on: root)
        addGbxSoil(on: root)
        addGbxCloth(on: root)
        addGbxBase(on: root)
        addGbxShadow(on: root)
        polishSoftLittleBluestemMossCrestMaterials(on: root)
    }

    private static func addGbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLittleBluestemMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbxStems(on root: SCNNode) {
        if root.childNode(withName: "htGbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLittleBluestemMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLittleBluestemMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGbxBees(on root: SCNNode) {
        if root.childNode(withName: "htGbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLittleBluestemMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbxDew(on root: SCNNode) {
        if root.childNode(withName: "htGbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLittleBluestemMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htGbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLittleBluestemMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLittleBluestemMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbxStone(on root: SCNNode) {
        if root.childNode(withName: "htGbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLittleBluestemMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htGbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLittleBluestemMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htGbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLittleBluestemMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbxBase(on root: SCNNode) {
        if root.childNode(withName: "htGbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLittleBluestemMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htGbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLittleBluestemMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLittleBluestemMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
