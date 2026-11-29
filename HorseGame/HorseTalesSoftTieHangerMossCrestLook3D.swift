import SceneKit
import UIKit

/// Soft HT SoftTieHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILWBlooms(on: root)
        addILWStems(on: root)
        addILWLeaves(on: root)
        addILWBees(on: root)
        addILWDew(on: root)
        addILWGrass(on: root)
        addILWButterfly(on: root)
        addILWStone(on: root)
        addILWSoil(on: root)
        addILWCloth(on: root)
        addILWBase(on: root)
        addILWShadow(on: root)
        polishSoftTieHangerMossCrestMaterials(on: root)
    }

    private static func addILWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILWStems(on root: SCNNode) {
        if root.childNode(withName: "htILWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILWBees(on root: SCNNode) {
        if root.childNode(withName: "htILWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILWDew(on root: SCNNode) {
        if root.childNode(withName: "htILWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILWGrass(on root: SCNNode) {
        if root.childNode(withName: "htILWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILWStone(on root: SCNNode) {
        if root.childNode(withName: "htILWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILWSoil(on root: SCNNode) {
        if root.childNode(withName: "htILWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILWCloth(on root: SCNNode) {
        if root.childNode(withName: "htILWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILWBase(on root: SCNNode) {
        if root.childNode(withName: "htILWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILWShadow(on root: SCNNode) {
        if root.childNode(withName: "htILWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTieHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
