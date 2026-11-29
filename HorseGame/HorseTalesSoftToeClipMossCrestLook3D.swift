import SceneKit
import UIKit

/// Soft HT SoftToeClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToeClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRicBlooms(on: root)
        addRicStems(on: root)
        addRicLeaves(on: root)
        addRicBees(on: root)
        addRicDew(on: root)
        addRicGrass(on: root)
        addRicButterfly(on: root)
        addRicStone(on: root)
        addRicSoil(on: root)
        addRicCloth(on: root)
        addRicBase(on: root)
        addRicShadow(on: root)
        polishSoftToeClipMossCrestMaterials(on: root)
    }

    private static func addRicBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRicBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softToeClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRicStems(on root: SCNNode) {
        if root.childNode(withName: "htRicStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softToeClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRicLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRicLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softToeClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRicBees(on root: SCNNode) {
        if root.childNode(withName: "htRicBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softToeClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRicDew(on root: SCNNode) {
        if root.childNode(withName: "htRicDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softToeClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRicGrass(on root: SCNNode) {
        if root.childNode(withName: "htRicGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softToeClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRicButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRicButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softToeClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRicStone(on root: SCNNode) {
        if root.childNode(withName: "htRicStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softToeClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRicSoil(on root: SCNNode) {
        if root.childNode(withName: "htRicSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softToeClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRicCloth(on root: SCNNode) {
        if root.childNode(withName: "htRicCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softToeClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRicBase(on root: SCNNode) {
        if root.childNode(withName: "htRicBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softToeClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRicShadow(on root: SCNNode) {
        if root.childNode(withName: "htRicShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRicShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softToeClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToeClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
