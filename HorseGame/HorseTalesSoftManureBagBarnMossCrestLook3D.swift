import SceneKit
import UIKit

/// Soft HT SoftManureBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYEBlooms(on: root)
        addGYEStems(on: root)
        addGYELeaves(on: root)
        addGYEBees(on: root)
        addGYEDew(on: root)
        addGYEGrass(on: root)
        addGYEButterfly(on: root)
        addGYEStone(on: root)
        addGYESoil(on: root)
        addGYECloth(on: root)
        addGYEBase(on: root)
        addGYEShadow(on: root)
        polishSoftManureBagBarnMossCrestMaterials(on: root)
    }

    private static func addGYEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYEStems(on root: SCNNode) {
        if root.childNode(withName: "htGYEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYEBees(on root: SCNNode) {
        if root.childNode(withName: "htGYEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYEDew(on root: SCNNode) {
        if root.childNode(withName: "htGYEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYEStone(on root: SCNNode) {
        if root.childNode(withName: "htGYEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYESoil(on root: SCNNode) {
        if root.childNode(withName: "htGYESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYECloth(on root: SCNNode) {
        if root.childNode(withName: "htGYECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYEBase(on root: SCNNode) {
        if root.childNode(withName: "htGYEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
