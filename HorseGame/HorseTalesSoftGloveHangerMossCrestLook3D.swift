import SceneKit
import UIKit

/// Soft HT SoftGloveHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEWBlooms(on: root)
        addIEWStems(on: root)
        addIEWLeaves(on: root)
        addIEWBees(on: root)
        addIEWDew(on: root)
        addIEWGrass(on: root)
        addIEWButterfly(on: root)
        addIEWStone(on: root)
        addIEWSoil(on: root)
        addIEWCloth(on: root)
        addIEWBase(on: root)
        addIEWShadow(on: root)
        polishSoftGloveHangerMossCrestMaterials(on: root)
    }

    private static func addIEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEWStems(on root: SCNNode) {
        if root.childNode(withName: "htIEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEWBees(on root: SCNNode) {
        if root.childNode(withName: "htIEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEWDew(on root: SCNNode) {
        if root.childNode(withName: "htIEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEWStone(on root: SCNNode) {
        if root.childNode(withName: "htIEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEWBase(on root: SCNNode) {
        if root.childNode(withName: "htIEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
