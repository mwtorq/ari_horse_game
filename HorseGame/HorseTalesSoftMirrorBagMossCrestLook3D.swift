import SceneKit
import UIKit

/// Soft HT SoftMirrorBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMirrorBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERTBlooms(on: root)
        addERTStems(on: root)
        addERTLeaves(on: root)
        addERTBees(on: root)
        addERTDew(on: root)
        addERTGrass(on: root)
        addERTButterfly(on: root)
        addERTStone(on: root)
        addERTSoil(on: root)
        addERTCloth(on: root)
        addERTBase(on: root)
        addERTShadow(on: root)
        polishSoftMirrorBagMossCrestMaterials(on: root)
    }

    private static func addERTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMirrorBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERTStems(on root: SCNNode) {
        if root.childNode(withName: "htERTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMirrorBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMirrorBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERTBees(on root: SCNNode) {
        if root.childNode(withName: "htERTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMirrorBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERTDew(on root: SCNNode) {
        if root.childNode(withName: "htERTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMirrorBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERTGrass(on root: SCNNode) {
        if root.childNode(withName: "htERTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMirrorBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMirrorBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERTStone(on root: SCNNode) {
        if root.childNode(withName: "htERTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMirrorBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERTSoil(on root: SCNNode) {
        if root.childNode(withName: "htERTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMirrorBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERTCloth(on root: SCNNode) {
        if root.childNode(withName: "htERTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMirrorBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERTBase(on root: SCNNode) {
        if root.childNode(withName: "htERTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMirrorBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERTShadow(on root: SCNNode) {
        if root.childNode(withName: "htERTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMirrorBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMirrorBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
