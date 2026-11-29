import SceneKit
import UIKit

/// Soft HT SoftCapPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXEBlooms(on: root)
        addJXEStems(on: root)
        addJXELeaves(on: root)
        addJXEBees(on: root)
        addJXEDew(on: root)
        addJXEGrass(on: root)
        addJXEButterfly(on: root)
        addJXEStone(on: root)
        addJXESoil(on: root)
        addJXECloth(on: root)
        addJXEBase(on: root)
        addJXEShadow(on: root)
        polishSoftCapPinBarnMossCrestMaterials(on: root)
    }

    private static func addJXEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXEStems(on root: SCNNode) {
        if root.childNode(withName: "htJXEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXEBees(on root: SCNNode) {
        if root.childNode(withName: "htJXEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXEDew(on root: SCNNode) {
        if root.childNode(withName: "htJXEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXEStone(on root: SCNNode) {
        if root.childNode(withName: "htJXEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXESoil(on root: SCNNode) {
        if root.childNode(withName: "htJXESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXECloth(on root: SCNNode) {
        if root.childNode(withName: "htJXECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXEBase(on root: SCNNode) {
        if root.childNode(withName: "htJXEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
