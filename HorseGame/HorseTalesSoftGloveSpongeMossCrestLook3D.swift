import SceneKit
import UIKit

/// Soft HT SoftGloveSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEEBlooms(on: root)
        addIEEStems(on: root)
        addIEELeaves(on: root)
        addIEEBees(on: root)
        addIEEDew(on: root)
        addIEEGrass(on: root)
        addIEEButterfly(on: root)
        addIEEStone(on: root)
        addIEESoil(on: root)
        addIEECloth(on: root)
        addIEEBase(on: root)
        addIEEShadow(on: root)
        polishSoftGloveSpongeMossCrestMaterials(on: root)
    }

    private static func addIEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEEStems(on root: SCNNode) {
        if root.childNode(withName: "htIEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEEBees(on root: SCNNode) {
        if root.childNode(withName: "htIEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEEDew(on root: SCNNode) {
        if root.childNode(withName: "htIEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEEStone(on root: SCNNode) {
        if root.childNode(withName: "htIEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEESoil(on root: SCNNode) {
        if root.childNode(withName: "htIEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEECloth(on root: SCNNode) {
        if root.childNode(withName: "htIEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEEBase(on root: SCNNode) {
        if root.childNode(withName: "htIEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
