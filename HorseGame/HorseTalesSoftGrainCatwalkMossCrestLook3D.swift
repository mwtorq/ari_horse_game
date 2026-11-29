import SceneKit
import UIKit

/// Soft HT SoftGrainCatwalkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainCatwalkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUTBlooms(on: root)
        addGUTStems(on: root)
        addGUTLeaves(on: root)
        addGUTBees(on: root)
        addGUTDew(on: root)
        addGUTGrass(on: root)
        addGUTButterfly(on: root)
        addGUTStone(on: root)
        addGUTSoil(on: root)
        addGUTCloth(on: root)
        addGUTBase(on: root)
        addGUTShadow(on: root)
        polishSoftGrainCatwalkMossCrestMaterials(on: root)
    }

    private static func addGUTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainCatwalkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUTStems(on root: SCNNode) {
        if root.childNode(withName: "htGUTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainCatwalkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainCatwalkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUTBees(on root: SCNNode) {
        if root.childNode(withName: "htGUTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainCatwalkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUTDew(on root: SCNNode) {
        if root.childNode(withName: "htGUTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainCatwalkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainCatwalkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainCatwalkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUTStone(on root: SCNNode) {
        if root.childNode(withName: "htGUTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainCatwalkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainCatwalkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainCatwalkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUTBase(on root: SCNNode) {
        if root.childNode(withName: "htGUTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainCatwalkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainCatwalkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainCatwalkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
