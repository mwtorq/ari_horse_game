import SceneKit
import UIKit

/// Soft HT SoftSplashBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSplashBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWNBlooms(on: root)
        addBWNStems(on: root)
        addBWNLeaves(on: root)
        addBWNBees(on: root)
        addBWNDew(on: root)
        addBWNGrass(on: root)
        addBWNButterfly(on: root)
        addBWNStone(on: root)
        addBWNSoil(on: root)
        addBWNCloth(on: root)
        addBWNBase(on: root)
        addBWNShadow(on: root)
        polishSoftSplashBoardMossCrestMaterials(on: root)
    }

    private static func addBWNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSplashBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWNStems(on root: SCNNode) {
        if root.childNode(withName: "htBWNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSplashBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSplashBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWNBees(on root: SCNNode) {
        if root.childNode(withName: "htBWNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSplashBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWNDew(on root: SCNNode) {
        if root.childNode(withName: "htBWNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSplashBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSplashBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSplashBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWNStone(on root: SCNNode) {
        if root.childNode(withName: "htBWNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSplashBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplashBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplashBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWNBase(on root: SCNNode) {
        if root.childNode(withName: "htBWNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplashBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWNShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplashBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSplashBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
