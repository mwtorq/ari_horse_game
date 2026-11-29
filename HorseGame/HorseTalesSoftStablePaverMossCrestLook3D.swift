import SceneKit
import UIKit

/// Soft HT SoftStablePaverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStablePaverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRCBlooms(on: root)
        addGRCStems(on: root)
        addGRCLeaves(on: root)
        addGRCBees(on: root)
        addGRCDew(on: root)
        addGRCGrass(on: root)
        addGRCButterfly(on: root)
        addGRCStone(on: root)
        addGRCSoil(on: root)
        addGRCCloth(on: root)
        addGRCBase(on: root)
        addGRCShadow(on: root)
        polishSoftStablePaverMossCrestMaterials(on: root)
    }

    private static func addGRCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStablePaverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRCStems(on root: SCNNode) {
        if root.childNode(withName: "htGRCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStablePaverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStablePaverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRCBees(on root: SCNNode) {
        if root.childNode(withName: "htGRCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStablePaverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRCDew(on root: SCNNode) {
        if root.childNode(withName: "htGRCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStablePaverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStablePaverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStablePaverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRCStone(on root: SCNNode) {
        if root.childNode(withName: "htGRCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStablePaverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStablePaverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStablePaverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRCBase(on root: SCNNode) {
        if root.childNode(withName: "htGRCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStablePaverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStablePaverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStablePaverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
