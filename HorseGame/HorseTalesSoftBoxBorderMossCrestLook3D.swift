import SceneKit
import UIKit

/// Soft HT SoftBoxBorderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoxBorderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOVBlooms(on: root)
        addAOVStems(on: root)
        addAOVLeaves(on: root)
        addAOVBees(on: root)
        addAOVDew(on: root)
        addAOVGrass(on: root)
        addAOVButterfly(on: root)
        addAOVStone(on: root)
        addAOVSoil(on: root)
        addAOVCloth(on: root)
        addAOVBase(on: root)
        addAOVShadow(on: root)
        polishSoftBoxBorderMossCrestMaterials(on: root)
    }

    private static func addAOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoxBorderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOVStems(on root: SCNNode) {
        if root.childNode(withName: "htAOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoxBorderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoxBorderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOVBees(on root: SCNNode) {
        if root.childNode(withName: "htAOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoxBorderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOVDew(on root: SCNNode) {
        if root.childNode(withName: "htAOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoxBorderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoxBorderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoxBorderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOVStone(on root: SCNNode) {
        if root.childNode(withName: "htAOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoxBorderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBoxBorderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBoxBorderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOVBase(on root: SCNNode) {
        if root.childNode(withName: "htAOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBoxBorderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBoxBorderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoxBorderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
