import SceneKit
import UIKit

/// Soft HT SoftFlashbackArrestorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlashbackArrestorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWYBlooms(on: root)
        addEWYStems(on: root)
        addEWYLeaves(on: root)
        addEWYBees(on: root)
        addEWYDew(on: root)
        addEWYGrass(on: root)
        addEWYButterfly(on: root)
        addEWYStone(on: root)
        addEWYSoil(on: root)
        addEWYCloth(on: root)
        addEWYBase(on: root)
        addEWYShadow(on: root)
        polishSoftFlashbackArrestorMossCrestMaterials(on: root)
    }

    private static func addEWYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlashbackArrestorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWYStems(on root: SCNNode) {
        if root.childNode(withName: "htEWYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlashbackArrestorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlashbackArrestorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWYBees(on root: SCNNode) {
        if root.childNode(withName: "htEWYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlashbackArrestorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWYDew(on root: SCNNode) {
        if root.childNode(withName: "htEWYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlashbackArrestorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlashbackArrestorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlashbackArrestorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWYStone(on root: SCNNode) {
        if root.childNode(withName: "htEWYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlashbackArrestorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlashbackArrestorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlashbackArrestorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWYBase(on root: SCNNode) {
        if root.childNode(withName: "htEWYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlashbackArrestorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlashbackArrestorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlashbackArrestorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
