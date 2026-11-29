import SceneKit
import UIKit

/// Soft HT SoftClematisVineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClematisVineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOLBlooms(on: root)
        addAOLStems(on: root)
        addAOLLeaves(on: root)
        addAOLBees(on: root)
        addAOLDew(on: root)
        addAOLGrass(on: root)
        addAOLButterfly(on: root)
        addAOLStone(on: root)
        addAOLSoil(on: root)
        addAOLCloth(on: root)
        addAOLBase(on: root)
        addAOLShadow(on: root)
        polishSoftClematisVineMossCrestMaterials(on: root)
    }

    private static func addAOLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softClematisVineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOLStems(on root: SCNNode) {
        if root.childNode(withName: "htAOLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softClematisVineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softClematisVineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOLBees(on root: SCNNode) {
        if root.childNode(withName: "htAOLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softClematisVineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOLDew(on root: SCNNode) {
        if root.childNode(withName: "htAOLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softClematisVineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softClematisVineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softClematisVineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOLStone(on root: SCNNode) {
        if root.childNode(withName: "htAOLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softClematisVineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softClematisVineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softClematisVineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOLBase(on root: SCNNode) {
        if root.childNode(withName: "htAOLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softClematisVineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softClematisVineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClematisVineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
