import SceneKit
import UIKit

/// Soft HT SoftInkwellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkwellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXskBlooms(on: root)
        addXskStems(on: root)
        addXskLeaves(on: root)
        addXskBees(on: root)
        addXskDew(on: root)
        addXskGrass(on: root)
        addXskButterfly(on: root)
        addXskStone(on: root)
        addXskSoil(on: root)
        addXskCloth(on: root)
        addXskBase(on: root)
        addXskShadow(on: root)
        polishSoftInkwellMossCrestMaterials(on: root)
    }

    private static func addXskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkwellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXskStems(on root: SCNNode) {
        if root.childNode(withName: "htXskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkwellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkwellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXskBees(on root: SCNNode) {
        if root.childNode(withName: "htXskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkwellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXskDew(on root: SCNNode) {
        if root.childNode(withName: "htXskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkwellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXskGrass(on root: SCNNode) {
        if root.childNode(withName: "htXskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkwellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkwellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXskStone(on root: SCNNode) {
        if root.childNode(withName: "htXskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkwellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXskSoil(on root: SCNNode) {
        if root.childNode(withName: "htXskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkwellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXskCloth(on root: SCNNode) {
        if root.childNode(withName: "htXskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkwellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXskBase(on root: SCNNode) {
        if root.childNode(withName: "htXskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkwellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXskShadow(on root: SCNNode) {
        if root.childNode(withName: "htXskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXskShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkwellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkwellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
