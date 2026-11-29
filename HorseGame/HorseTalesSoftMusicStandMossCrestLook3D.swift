import SceneKit
import UIKit

/// Soft HT SoftMusicStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMusicStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEkuBlooms(on: root)
        addEkuStems(on: root)
        addEkuLeaves(on: root)
        addEkuBees(on: root)
        addEkuDew(on: root)
        addEkuGrass(on: root)
        addEkuButterfly(on: root)
        addEkuStone(on: root)
        addEkuSoil(on: root)
        addEkuCloth(on: root)
        addEkuBase(on: root)
        addEkuShadow(on: root)
        polishSoftMusicStandMossCrestMaterials(on: root)
    }

    private static func addEkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMusicStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkuStems(on root: SCNNode) {
        if root.childNode(withName: "htEkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMusicStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMusicStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEkuBees(on root: SCNNode) {
        if root.childNode(withName: "htEkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMusicStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkuDew(on root: SCNNode) {
        if root.childNode(withName: "htEkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMusicStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htEkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMusicStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMusicStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkuStone(on root: SCNNode) {
        if root.childNode(withName: "htEkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMusicStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htEkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMusicStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htEkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMusicStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkuBase(on root: SCNNode) {
        if root.childNode(withName: "htEkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMusicStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htEkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkuShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMusicStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMusicStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
