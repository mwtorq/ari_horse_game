import SceneKit
import UIKit

/// Soft HT SoftKaffirRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKaffirRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGWBlooms(on: root)
        addAGWStems(on: root)
        addAGWLeaves(on: root)
        addAGWBees(on: root)
        addAGWDew(on: root)
        addAGWGrass(on: root)
        addAGWButterfly(on: root)
        addAGWStone(on: root)
        addAGWSoil(on: root)
        addAGWCloth(on: root)
        addAGWBase(on: root)
        addAGWShadow(on: root)
        polishSoftKaffirRowMossCrestMaterials(on: root)
    }

    private static func addAGWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKaffirRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGWStems(on root: SCNNode) {
        if root.childNode(withName: "htAGWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKaffirRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKaffirRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGWBees(on root: SCNNode) {
        if root.childNode(withName: "htAGWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKaffirRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGWDew(on root: SCNNode) {
        if root.childNode(withName: "htAGWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKaffirRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKaffirRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKaffirRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGWStone(on root: SCNNode) {
        if root.childNode(withName: "htAGWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKaffirRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaffirRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaffirRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGWBase(on root: SCNNode) {
        if root.childNode(withName: "htAGWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaffirRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaffirRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKaffirRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
