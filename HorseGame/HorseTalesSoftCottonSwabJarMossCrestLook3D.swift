import SceneKit
import UIKit

/// Soft HT SoftCottonSwabJarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCottonSwabJarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZEBlooms(on: root)
        addDZEStems(on: root)
        addDZELeaves(on: root)
        addDZEBees(on: root)
        addDZEDew(on: root)
        addDZEGrass(on: root)
        addDZEButterfly(on: root)
        addDZEStone(on: root)
        addDZESoil(on: root)
        addDZECloth(on: root)
        addDZEBase(on: root)
        addDZEShadow(on: root)
        polishSoftCottonSwabJarMossCrestMaterials(on: root)
    }

    private static func addDZEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCottonSwabJarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZEStems(on root: SCNNode) {
        if root.childNode(withName: "htDZEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCottonSwabJarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCottonSwabJarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZEBees(on root: SCNNode) {
        if root.childNode(withName: "htDZEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCottonSwabJarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZEDew(on root: SCNNode) {
        if root.childNode(withName: "htDZEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCottonSwabJarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCottonSwabJarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCottonSwabJarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZEStone(on root: SCNNode) {
        if root.childNode(withName: "htDZEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCottonSwabJarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZESoil(on root: SCNNode) {
        if root.childNode(withName: "htDZESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonSwabJarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZECloth(on root: SCNNode) {
        if root.childNode(withName: "htDZECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonSwabJarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZEBase(on root: SCNNode) {
        if root.childNode(withName: "htDZEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonSwabJarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonSwabJarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCottonSwabJarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
