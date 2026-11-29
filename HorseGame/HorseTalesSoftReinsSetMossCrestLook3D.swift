import SceneKit
import UIKit

/// Soft HT SoftReinsSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWCBlooms(on: root)
        addAWCStems(on: root)
        addAWCLeaves(on: root)
        addAWCBees(on: root)
        addAWCDew(on: root)
        addAWCGrass(on: root)
        addAWCButterfly(on: root)
        addAWCStone(on: root)
        addAWCSoil(on: root)
        addAWCCloth(on: root)
        addAWCBase(on: root)
        addAWCShadow(on: root)
        polishSoftReinsSetMossCrestMaterials(on: root)
    }

    private static func addAWCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWCStems(on root: SCNNode) {
        if root.childNode(withName: "htAWCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWCBees(on root: SCNNode) {
        if root.childNode(withName: "htAWCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWCDew(on root: SCNNode) {
        if root.childNode(withName: "htAWCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWCStone(on root: SCNNode) {
        if root.childNode(withName: "htAWCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWCBase(on root: SCNNode) {
        if root.childNode(withName: "htAWCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
