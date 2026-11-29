import SceneKit
import UIKit

/// Soft HT SoftRivetAssortMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRivetAssortMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESUBlooms(on: root)
        addESUStems(on: root)
        addESULeaves(on: root)
        addESUBees(on: root)
        addESUDew(on: root)
        addESUGrass(on: root)
        addESUButterfly(on: root)
        addESUStone(on: root)
        addESUSoil(on: root)
        addESUCloth(on: root)
        addESUBase(on: root)
        addESUShadow(on: root)
        polishSoftRivetAssortMossCrestMaterials(on: root)
    }

    private static func addESUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRivetAssortMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESUStems(on root: SCNNode) {
        if root.childNode(withName: "htESUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRivetAssortMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESULeaves(on root: SCNNode) {
        if root.childNode(withName: "htESULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRivetAssortMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESUBees(on root: SCNNode) {
        if root.childNode(withName: "htESUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRivetAssortMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESUDew(on root: SCNNode) {
        if root.childNode(withName: "htESUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRivetAssortMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESUGrass(on root: SCNNode) {
        if root.childNode(withName: "htESUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRivetAssortMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRivetAssortMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESUStone(on root: SCNNode) {
        if root.childNode(withName: "htESUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRivetAssortMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESUSoil(on root: SCNNode) {
        if root.childNode(withName: "htESUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRivetAssortMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESUCloth(on root: SCNNode) {
        if root.childNode(withName: "htESUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRivetAssortMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESUBase(on root: SCNNode) {
        if root.childNode(withName: "htESUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRivetAssortMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESUShadow(on root: SCNNode) {
        if root.childNode(withName: "htESUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRivetAssortMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRivetAssortMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
