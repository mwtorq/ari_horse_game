import SceneKit
import UIKit

/// Soft HT SoftMorningMistMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMorningMistMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSoyBlooms(on: root)
        addSoyStems(on: root)
        addSoyLeaves(on: root)
        addSoyBees(on: root)
        addSoyDew(on: root)
        addSoyGrass(on: root)
        addSoyButterfly(on: root)
        addSoyStone(on: root)
        addSoySoil(on: root)
        addSoyCloth(on: root)
        addSoyBase(on: root)
        addSoyShadow(on: root)
        polishSoftMorningMistMossCrestMaterials(on: root)
    }

    private static func addSoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMorningMistMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSoyStems(on root: SCNNode) {
        if root.childNode(withName: "htSoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMorningMistMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMorningMistMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSoyBees(on root: SCNNode) {
        if root.childNode(withName: "htSoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMorningMistMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSoyDew(on root: SCNNode) {
        if root.childNode(withName: "htSoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMorningMistMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htSoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMorningMistMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMorningMistMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSoyStone(on root: SCNNode) {
        if root.childNode(withName: "htSoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMorningMistMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSoySoil(on root: SCNNode) {
        if root.childNode(withName: "htSoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoySoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMorningMistMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htSoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMorningMistMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSoyBase(on root: SCNNode) {
        if root.childNode(withName: "htSoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMorningMistMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htSoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoyShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMorningMistMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMorningMistMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
