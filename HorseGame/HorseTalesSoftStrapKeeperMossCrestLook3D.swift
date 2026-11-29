import SceneKit
import UIKit

/// Soft HT SoftStrapKeeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapKeeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOEBlooms(on: root)
        addKOEStems(on: root)
        addKOELeaves(on: root)
        addKOEBees(on: root)
        addKOEDew(on: root)
        addKOEGrass(on: root)
        addKOEButterfly(on: root)
        addKOEStone(on: root)
        addKOESoil(on: root)
        addKOECloth(on: root)
        addKOEBase(on: root)
        addKOEShadow(on: root)
        polishSoftStrapKeeperMossCrestMaterials(on: root)
    }

    private static func addKOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapKeeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOEStems(on root: SCNNode) {
        if root.childNode(withName: "htKOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapKeeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapKeeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOEBees(on root: SCNNode) {
        if root.childNode(withName: "htKOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapKeeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOEDew(on root: SCNNode) {
        if root.childNode(withName: "htKOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapKeeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapKeeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapKeeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOEStone(on root: SCNNode) {
        if root.childNode(withName: "htKOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapKeeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOESoil(on root: SCNNode) {
        if root.childNode(withName: "htKOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapKeeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOECloth(on root: SCNNode) {
        if root.childNode(withName: "htKOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapKeeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOEBase(on root: SCNNode) {
        if root.childNode(withName: "htKOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapKeeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapKeeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapKeeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
