import SceneKit
import UIKit

/// Soft HT SoftGrainGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUEBlooms(on: root)
        addGUEStems(on: root)
        addGUELeaves(on: root)
        addGUEBees(on: root)
        addGUEDew(on: root)
        addGUEGrass(on: root)
        addGUEButterfly(on: root)
        addGUEStone(on: root)
        addGUESoil(on: root)
        addGUECloth(on: root)
        addGUEBase(on: root)
        addGUEShadow(on: root)
        polishSoftGrainGateMossCrestMaterials(on: root)
    }

    private static func addGUEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUEStems(on root: SCNNode) {
        if root.childNode(withName: "htGUEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUEBees(on root: SCNNode) {
        if root.childNode(withName: "htGUEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUEDew(on root: SCNNode) {
        if root.childNode(withName: "htGUEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUEStone(on root: SCNNode) {
        if root.childNode(withName: "htGUEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUESoil(on root: SCNNode) {
        if root.childNode(withName: "htGUESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUECloth(on root: SCNNode) {
        if root.childNode(withName: "htGUECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUEBase(on root: SCNNode) {
        if root.childNode(withName: "htGUEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
