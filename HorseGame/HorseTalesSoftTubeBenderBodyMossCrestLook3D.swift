import SceneKit
import UIKit

/// Soft HT SoftTubeBenderBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeBenderBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVEBlooms(on: root)
        addEVEStems(on: root)
        addEVELeaves(on: root)
        addEVEBees(on: root)
        addEVEDew(on: root)
        addEVEGrass(on: root)
        addEVEButterfly(on: root)
        addEVEStone(on: root)
        addEVESoil(on: root)
        addEVECloth(on: root)
        addEVEBase(on: root)
        addEVEShadow(on: root)
        polishSoftTubeBenderBodyMossCrestMaterials(on: root)
    }

    private static func addEVEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeBenderBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVEStems(on root: SCNNode) {
        if root.childNode(withName: "htEVEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeBenderBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeBenderBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVEBees(on root: SCNNode) {
        if root.childNode(withName: "htEVEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeBenderBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVEDew(on root: SCNNode) {
        if root.childNode(withName: "htEVEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeBenderBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeBenderBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeBenderBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVEStone(on root: SCNNode) {
        if root.childNode(withName: "htEVEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeBenderBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVESoil(on root: SCNNode) {
        if root.childNode(withName: "htEVESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeBenderBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVECloth(on root: SCNNode) {
        if root.childNode(withName: "htEVECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeBenderBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVEBase(on root: SCNNode) {
        if root.childNode(withName: "htEVEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeBenderBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeBenderBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeBenderBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
