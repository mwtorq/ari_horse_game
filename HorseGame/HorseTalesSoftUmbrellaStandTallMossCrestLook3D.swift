import SceneKit
import UIKit

/// Soft HT SoftUmbrellaStandTallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUmbrellaStandTallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAEBlooms(on: root)
        addEAEStems(on: root)
        addEAELeaves(on: root)
        addEAEBees(on: root)
        addEAEDew(on: root)
        addEAEGrass(on: root)
        addEAEButterfly(on: root)
        addEAEStone(on: root)
        addEAESoil(on: root)
        addEAECloth(on: root)
        addEAEBase(on: root)
        addEAEShadow(on: root)
        polishSoftUmbrellaStandTallMossCrestMaterials(on: root)
    }

    private static func addEAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softUmbrellaStandTallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAEStems(on root: SCNNode) {
        if root.childNode(withName: "htEAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softUmbrellaStandTallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softUmbrellaStandTallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAEBees(on root: SCNNode) {
        if root.childNode(withName: "htEAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softUmbrellaStandTallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAEDew(on root: SCNNode) {
        if root.childNode(withName: "htEAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softUmbrellaStandTallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softUmbrellaStandTallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softUmbrellaStandTallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAEStone(on root: SCNNode) {
        if root.childNode(withName: "htEAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softUmbrellaStandTallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAESoil(on root: SCNNode) {
        if root.childNode(withName: "htEAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUmbrellaStandTallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAECloth(on root: SCNNode) {
        if root.childNode(withName: "htEAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUmbrellaStandTallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAEBase(on root: SCNNode) {
        if root.childNode(withName: "htEAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUmbrellaStandTallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUmbrellaStandTallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUmbrellaStandTallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
