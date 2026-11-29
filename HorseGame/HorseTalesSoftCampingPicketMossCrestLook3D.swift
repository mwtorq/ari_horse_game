import SceneKit
import UIKit

/// Soft HT SoftCampingPicketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCampingPicketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNWBlooms(on: root)
        addCNWStems(on: root)
        addCNWLeaves(on: root)
        addCNWBees(on: root)
        addCNWDew(on: root)
        addCNWGrass(on: root)
        addCNWButterfly(on: root)
        addCNWStone(on: root)
        addCNWSoil(on: root)
        addCNWCloth(on: root)
        addCNWBase(on: root)
        addCNWShadow(on: root)
        polishSoftCampingPicketMossCrestMaterials(on: root)
    }

    private static func addCNWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCampingPicketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNWStems(on root: SCNNode) {
        if root.childNode(withName: "htCNWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCampingPicketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCampingPicketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNWBees(on root: SCNNode) {
        if root.childNode(withName: "htCNWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCampingPicketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNWDew(on root: SCNNode) {
        if root.childNode(withName: "htCNWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCampingPicketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCampingPicketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCampingPicketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNWStone(on root: SCNNode) {
        if root.childNode(withName: "htCNWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCampingPicketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCampingPicketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCampingPicketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNWBase(on root: SCNNode) {
        if root.childNode(withName: "htCNWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCampingPicketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCampingPicketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCampingPicketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
