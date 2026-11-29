import SceneKit
import UIKit

/// Soft HT SoftCurbChainRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurbChainRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLUBlooms(on: root)
        addGLUStems(on: root)
        addGLULeaves(on: root)
        addGLUBees(on: root)
        addGLUDew(on: root)
        addGLUGrass(on: root)
        addGLUButterfly(on: root)
        addGLUStone(on: root)
        addGLUSoil(on: root)
        addGLUCloth(on: root)
        addGLUBase(on: root)
        addGLUShadow(on: root)
        polishSoftCurbChainRaceMossCrestMaterials(on: root)
    }

    private static func addGLUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurbChainRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLUStems(on root: SCNNode) {
        if root.childNode(withName: "htGLUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurbChainRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurbChainRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLUBees(on root: SCNNode) {
        if root.childNode(withName: "htGLUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurbChainRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLUDew(on root: SCNNode) {
        if root.childNode(withName: "htGLUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurbChainRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurbChainRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurbChainRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLUStone(on root: SCNNode) {
        if root.childNode(withName: "htGLUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurbChainRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurbChainRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurbChainRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLUBase(on root: SCNNode) {
        if root.childNode(withName: "htGLUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurbChainRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurbChainRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurbChainRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
