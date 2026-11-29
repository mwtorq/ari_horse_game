import SceneKit
import UIKit

/// Soft HT SoftStethoscopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStethoscopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAUBlooms(on: root)
        addBAUStems(on: root)
        addBAULeaves(on: root)
        addBAUBees(on: root)
        addBAUDew(on: root)
        addBAUGrass(on: root)
        addBAUButterfly(on: root)
        addBAUStone(on: root)
        addBAUSoil(on: root)
        addBAUCloth(on: root)
        addBAUBase(on: root)
        addBAUShadow(on: root)
        polishSoftStethoscopeMossCrestMaterials(on: root)
    }

    private static func addBAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStethoscopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAUStems(on root: SCNNode) {
        if root.childNode(withName: "htBAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStethoscopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStethoscopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAUBees(on root: SCNNode) {
        if root.childNode(withName: "htBAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStethoscopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAUDew(on root: SCNNode) {
        if root.childNode(withName: "htBAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStethoscopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStethoscopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStethoscopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAUStone(on root: SCNNode) {
        if root.childNode(withName: "htBAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStethoscopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStethoscopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStethoscopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAUBase(on root: SCNNode) {
        if root.childNode(withName: "htBAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStethoscopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStethoscopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStethoscopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
