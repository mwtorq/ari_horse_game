import SceneKit
import UIKit

/// Soft HT SoftYogurtIncubatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYogurtIncubatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUEBlooms(on: root)
        addDUEStems(on: root)
        addDUELeaves(on: root)
        addDUEBees(on: root)
        addDUEDew(on: root)
        addDUEGrass(on: root)
        addDUEButterfly(on: root)
        addDUEStone(on: root)
        addDUESoil(on: root)
        addDUECloth(on: root)
        addDUEBase(on: root)
        addDUEShadow(on: root)
        polishSoftYogurtIncubatorMossCrestMaterials(on: root)
    }

    private static func addDUEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softYogurtIncubatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUEStems(on root: SCNNode) {
        if root.childNode(withName: "htDUEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softYogurtIncubatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softYogurtIncubatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUEBees(on root: SCNNode) {
        if root.childNode(withName: "htDUEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softYogurtIncubatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUEDew(on root: SCNNode) {
        if root.childNode(withName: "htDUEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softYogurtIncubatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softYogurtIncubatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softYogurtIncubatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUEStone(on root: SCNNode) {
        if root.childNode(withName: "htDUEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softYogurtIncubatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUESoil(on root: SCNNode) {
        if root.childNode(withName: "htDUESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYogurtIncubatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUECloth(on root: SCNNode) {
        if root.childNode(withName: "htDUECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYogurtIncubatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUEBase(on root: SCNNode) {
        if root.childNode(withName: "htDUEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYogurtIncubatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYogurtIncubatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYogurtIncubatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
