import SceneKit
import UIKit

/// Soft HT SoftColdLaserBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColdLaserBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIEBlooms(on: root)
        addGIEStems(on: root)
        addGIELeaves(on: root)
        addGIEBees(on: root)
        addGIEDew(on: root)
        addGIEGrass(on: root)
        addGIEButterfly(on: root)
        addGIEStone(on: root)
        addGIESoil(on: root)
        addGIECloth(on: root)
        addGIEBase(on: root)
        addGIEShadow(on: root)
        polishSoftColdLaserBarnMossCrestMaterials(on: root)
    }

    private static func addGIEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softColdLaserBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIEStems(on root: SCNNode) {
        if root.childNode(withName: "htGIEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softColdLaserBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softColdLaserBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIEBees(on root: SCNNode) {
        if root.childNode(withName: "htGIEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softColdLaserBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIEDew(on root: SCNNode) {
        if root.childNode(withName: "htGIEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softColdLaserBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softColdLaserBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softColdLaserBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIEStone(on root: SCNNode) {
        if root.childNode(withName: "htGIEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softColdLaserBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIESoil(on root: SCNNode) {
        if root.childNode(withName: "htGIESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColdLaserBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIECloth(on root: SCNNode) {
        if root.childNode(withName: "htGIECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColdLaserBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIEBase(on root: SCNNode) {
        if root.childNode(withName: "htGIEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColdLaserBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColdLaserBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColdLaserBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
