import SceneKit
import UIKit

/// Soft HT SoftFusePullerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFusePullerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDEBlooms(on: root)
        addEDEStems(on: root)
        addEDELeaves(on: root)
        addEDEBees(on: root)
        addEDEDew(on: root)
        addEDEGrass(on: root)
        addEDEButterfly(on: root)
        addEDEStone(on: root)
        addEDESoil(on: root)
        addEDECloth(on: root)
        addEDEBase(on: root)
        addEDEShadow(on: root)
        polishSoftFusePullerMossCrestMaterials(on: root)
    }

    private static func addEDEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFusePullerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDEStems(on root: SCNNode) {
        if root.childNode(withName: "htEDEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFusePullerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFusePullerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDEBees(on root: SCNNode) {
        if root.childNode(withName: "htEDEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFusePullerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDEDew(on root: SCNNode) {
        if root.childNode(withName: "htEDEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFusePullerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFusePullerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFusePullerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDEStone(on root: SCNNode) {
        if root.childNode(withName: "htEDEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFusePullerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDESoil(on root: SCNNode) {
        if root.childNode(withName: "htEDESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFusePullerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDECloth(on root: SCNNode) {
        if root.childNode(withName: "htEDECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFusePullerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDEBase(on root: SCNNode) {
        if root.childNode(withName: "htEDEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFusePullerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFusePullerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFusePullerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
