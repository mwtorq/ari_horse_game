import SceneKit
import UIKit

/// Soft HT SoftHydrophaneOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHydrophaneOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFEBlooms(on: root)
        addFFEStems(on: root)
        addFFELeaves(on: root)
        addFFEBees(on: root)
        addFFEDew(on: root)
        addFFEGrass(on: root)
        addFFEButterfly(on: root)
        addFFEStone(on: root)
        addFFESoil(on: root)
        addFFECloth(on: root)
        addFFEBase(on: root)
        addFFEShadow(on: root)
        polishSoftHydrophaneOilMossCrestMaterials(on: root)
    }

    private static func addFFEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHydrophaneOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFEStems(on root: SCNNode) {
        if root.childNode(withName: "htFFEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHydrophaneOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHydrophaneOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFEBees(on root: SCNNode) {
        if root.childNode(withName: "htFFEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHydrophaneOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFEDew(on root: SCNNode) {
        if root.childNode(withName: "htFFEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHydrophaneOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHydrophaneOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHydrophaneOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFEStone(on root: SCNNode) {
        if root.childNode(withName: "htFFEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHydrophaneOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFESoil(on root: SCNNode) {
        if root.childNode(withName: "htFFESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHydrophaneOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFECloth(on root: SCNNode) {
        if root.childNode(withName: "htFFECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHydrophaneOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFEBase(on root: SCNNode) {
        if root.childNode(withName: "htFFEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHydrophaneOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHydrophaneOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHydrophaneOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
