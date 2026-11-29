import SceneKit
import UIKit

/// Soft HT SoftArtStoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArtStoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEkiBlooms(on: root)
        addEkiStems(on: root)
        addEkiLeaves(on: root)
        addEkiBees(on: root)
        addEkiDew(on: root)
        addEkiGrass(on: root)
        addEkiButterfly(on: root)
        addEkiStone(on: root)
        addEkiSoil(on: root)
        addEkiCloth(on: root)
        addEkiBase(on: root)
        addEkiShadow(on: root)
        polishSoftArtStoolMossCrestMaterials(on: root)
    }

    private static func addEkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArtStoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkiStems(on root: SCNNode) {
        if root.childNode(withName: "htEkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArtStoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArtStoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEkiBees(on root: SCNNode) {
        if root.childNode(withName: "htEkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArtStoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkiDew(on root: SCNNode) {
        if root.childNode(withName: "htEkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArtStoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArtStoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArtStoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkiStone(on root: SCNNode) {
        if root.childNode(withName: "htEkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArtStoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArtStoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArtStoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkiBase(on root: SCNNode) {
        if root.childNode(withName: "htEkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArtStoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArtStoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArtStoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
