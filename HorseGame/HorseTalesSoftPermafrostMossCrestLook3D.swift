import SceneKit
import UIKit

/// Soft HT SoftPermafrostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPermafrostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSszBlooms(on: root)
        addSszStems(on: root)
        addSszLeaves(on: root)
        addSszBees(on: root)
        addSszDew(on: root)
        addSszGrass(on: root)
        addSszButterfly(on: root)
        addSszStone(on: root)
        addSszSoil(on: root)
        addSszCloth(on: root)
        addSszBase(on: root)
        addSszShadow(on: root)
        polishSoftPermafrostMossCrestMaterials(on: root)
    }

    private static func addSszBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSszBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPermafrostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSszStems(on root: SCNNode) {
        if root.childNode(withName: "htSszStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPermafrostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSszLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSszLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPermafrostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSszBees(on root: SCNNode) {
        if root.childNode(withName: "htSszBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPermafrostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSszDew(on root: SCNNode) {
        if root.childNode(withName: "htSszDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPermafrostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSszGrass(on root: SCNNode) {
        if root.childNode(withName: "htSszGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPermafrostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSszButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSszButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPermafrostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSszStone(on root: SCNNode) {
        if root.childNode(withName: "htSszStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPermafrostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSszSoil(on root: SCNNode) {
        if root.childNode(withName: "htSszSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPermafrostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSszCloth(on root: SCNNode) {
        if root.childNode(withName: "htSszCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPermafrostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSszBase(on root: SCNNode) {
        if root.childNode(withName: "htSszBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPermafrostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSszShadow(on root: SCNNode) {
        if root.childNode(withName: "htSszShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSszShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPermafrostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPermafrostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
