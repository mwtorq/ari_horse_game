import SceneKit
import UIKit

/// Soft HT SoftButteringIronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButteringIronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEVBlooms(on: root)
        addCEVStems(on: root)
        addCEVLeaves(on: root)
        addCEVBees(on: root)
        addCEVDew(on: root)
        addCEVGrass(on: root)
        addCEVButterfly(on: root)
        addCEVStone(on: root)
        addCEVSoil(on: root)
        addCEVCloth(on: root)
        addCEVBase(on: root)
        addCEVShadow(on: root)
        polishSoftButteringIronMossCrestMaterials(on: root)
    }

    private static func addCEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softButteringIronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEVStems(on root: SCNNode) {
        if root.childNode(withName: "htCEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softButteringIronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softButteringIronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEVBees(on root: SCNNode) {
        if root.childNode(withName: "htCEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softButteringIronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEVDew(on root: SCNNode) {
        if root.childNode(withName: "htCEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softButteringIronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softButteringIronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softButteringIronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEVStone(on root: SCNNode) {
        if root.childNode(withName: "htCEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softButteringIronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButteringIronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButteringIronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEVBase(on root: SCNNode) {
        if root.childNode(withName: "htCEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButteringIronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButteringIronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButteringIronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
