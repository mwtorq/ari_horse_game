import SceneKit
import UIKit

/// Soft HT SoftMothBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMothBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACTBlooms(on: root)
        addACTStems(on: root)
        addACTLeaves(on: root)
        addACTBees(on: root)
        addACTDew(on: root)
        addACTGrass(on: root)
        addACTButterfly(on: root)
        addACTStone(on: root)
        addACTSoil(on: root)
        addACTCloth(on: root)
        addACTBase(on: root)
        addACTShadow(on: root)
        polishSoftMothBeanMossCrestMaterials(on: root)
    }

    private static func addACTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMothBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACTStems(on root: SCNNode) {
        if root.childNode(withName: "htACTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMothBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMothBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACTBees(on root: SCNNode) {
        if root.childNode(withName: "htACTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMothBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACTDew(on root: SCNNode) {
        if root.childNode(withName: "htACTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMothBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACTGrass(on root: SCNNode) {
        if root.childNode(withName: "htACTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMothBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMothBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACTStone(on root: SCNNode) {
        if root.childNode(withName: "htACTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMothBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACTSoil(on root: SCNNode) {
        if root.childNode(withName: "htACTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMothBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACTCloth(on root: SCNNode) {
        if root.childNode(withName: "htACTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMothBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACTBase(on root: SCNNode) {
        if root.childNode(withName: "htACTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMothBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACTShadow(on root: SCNNode) {
        if root.childNode(withName: "htACTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMothBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMothBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
