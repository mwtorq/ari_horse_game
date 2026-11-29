import SceneKit
import UIKit

/// Soft HT SoftPennantPurpleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantPurpleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVEBlooms(on: root)
        addIVEStems(on: root)
        addIVELeaves(on: root)
        addIVEBees(on: root)
        addIVEDew(on: root)
        addIVEGrass(on: root)
        addIVEButterfly(on: root)
        addIVEStone(on: root)
        addIVESoil(on: root)
        addIVECloth(on: root)
        addIVEBase(on: root)
        addIVEShadow(on: root)
        polishSoftPennantPurpleMossCrestMaterials(on: root)
    }

    private static func addIVEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantPurpleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVEStems(on root: SCNNode) {
        if root.childNode(withName: "htIVEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantPurpleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantPurpleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVEBees(on root: SCNNode) {
        if root.childNode(withName: "htIVEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantPurpleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVEDew(on root: SCNNode) {
        if root.childNode(withName: "htIVEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantPurpleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantPurpleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantPurpleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVEStone(on root: SCNNode) {
        if root.childNode(withName: "htIVEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantPurpleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVESoil(on root: SCNNode) {
        if root.childNode(withName: "htIVESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantPurpleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVECloth(on root: SCNNode) {
        if root.childNode(withName: "htIVECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantPurpleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVEBase(on root: SCNNode) {
        if root.childNode(withName: "htIVEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantPurpleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantPurpleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantPurpleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
