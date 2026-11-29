import SceneKit
import UIKit

/// Soft HT SoftSoftRimeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoftRimeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIamBlooms(on: root)
        addIamStems(on: root)
        addIamLeaves(on: root)
        addIamBees(on: root)
        addIamDew(on: root)
        addIamGrass(on: root)
        addIamButterfly(on: root)
        addIamStone(on: root)
        addIamSoil(on: root)
        addIamCloth(on: root)
        addIamBase(on: root)
        addIamShadow(on: root)
        polishSoftSoftRimeMossCrestMaterials(on: root)
    }

    private static func addIamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoftRimeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIamStems(on root: SCNNode) {
        if root.childNode(withName: "htIamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoftRimeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoftRimeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIamBees(on root: SCNNode) {
        if root.childNode(withName: "htIamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoftRimeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIamDew(on root: SCNNode) {
        if root.childNode(withName: "htIamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoftRimeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIamGrass(on root: SCNNode) {
        if root.childNode(withName: "htIamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoftRimeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoftRimeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIamStone(on root: SCNNode) {
        if root.childNode(withName: "htIamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoftRimeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIamSoil(on root: SCNNode) {
        if root.childNode(withName: "htIamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoftRimeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIamCloth(on root: SCNNode) {
        if root.childNode(withName: "htIamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoftRimeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIamBase(on root: SCNNode) {
        if root.childNode(withName: "htIamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoftRimeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIamShadow(on root: SCNNode) {
        if root.childNode(withName: "htIamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIamShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoftRimeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoftRimeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
