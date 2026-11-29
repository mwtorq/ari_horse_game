import SceneKit
import UIKit

/// Soft HT SoftFescueTuftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFescueTuftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPbxBlooms(on: root)
        addPbxStems(on: root)
        addPbxLeaves(on: root)
        addPbxBees(on: root)
        addPbxDew(on: root)
        addPbxGrass(on: root)
        addPbxButterfly(on: root)
        addPbxStone(on: root)
        addPbxSoil(on: root)
        addPbxCloth(on: root)
        addPbxBase(on: root)
        addPbxShadow(on: root)
        polishSoftFescueTuftMossCrestMaterials(on: root)
    }

    private static func addPbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFescueTuftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbxStems(on root: SCNNode) {
        if root.childNode(withName: "htPbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFescueTuftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFescueTuftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPbxBees(on root: SCNNode) {
        if root.childNode(withName: "htPbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFescueTuftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbxDew(on root: SCNNode) {
        if root.childNode(withName: "htPbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFescueTuftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htPbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFescueTuftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFescueTuftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbxStone(on root: SCNNode) {
        if root.childNode(withName: "htPbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFescueTuftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htPbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFescueTuftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htPbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFescueTuftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbxBase(on root: SCNNode) {
        if root.childNode(withName: "htPbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFescueTuftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htPbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFescueTuftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFescueTuftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
