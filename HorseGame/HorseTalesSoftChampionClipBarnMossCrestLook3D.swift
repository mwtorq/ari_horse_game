import SceneKit
import UIKit

/// Soft HT SoftChampionClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCEBlooms(on: root)
        addJCEStems(on: root)
        addJCELeaves(on: root)
        addJCEBees(on: root)
        addJCEDew(on: root)
        addJCEGrass(on: root)
        addJCEButterfly(on: root)
        addJCEStone(on: root)
        addJCESoil(on: root)
        addJCECloth(on: root)
        addJCEBase(on: root)
        addJCEShadow(on: root)
        polishSoftChampionClipBarnMossCrestMaterials(on: root)
    }

    private static func addJCEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCEStems(on root: SCNNode) {
        if root.childNode(withName: "htJCEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCEBees(on root: SCNNode) {
        if root.childNode(withName: "htJCEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCEDew(on root: SCNNode) {
        if root.childNode(withName: "htJCEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCEStone(on root: SCNNode) {
        if root.childNode(withName: "htJCEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCESoil(on root: SCNNode) {
        if root.childNode(withName: "htJCESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCECloth(on root: SCNNode) {
        if root.childNode(withName: "htJCECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCEBase(on root: SCNNode) {
        if root.childNode(withName: "htJCEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
