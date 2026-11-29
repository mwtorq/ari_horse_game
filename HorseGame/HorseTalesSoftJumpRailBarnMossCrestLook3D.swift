import SceneKit
import UIKit

/// Soft HT SoftJumpRailBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpRailBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMCBlooms(on: root)
        addFMCStems(on: root)
        addFMCLeaves(on: root)
        addFMCBees(on: root)
        addFMCDew(on: root)
        addFMCGrass(on: root)
        addFMCButterfly(on: root)
        addFMCStone(on: root)
        addFMCSoil(on: root)
        addFMCCloth(on: root)
        addFMCBase(on: root)
        addFMCShadow(on: root)
        polishSoftJumpRailBarnMossCrestMaterials(on: root)
    }

    private static func addFMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpRailBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMCStems(on root: SCNNode) {
        if root.childNode(withName: "htFMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpRailBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpRailBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMCBees(on root: SCNNode) {
        if root.childNode(withName: "htFMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpRailBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMCDew(on root: SCNNode) {
        if root.childNode(withName: "htFMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpRailBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpRailBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpRailBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMCStone(on root: SCNNode) {
        if root.childNode(withName: "htFMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpRailBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpRailBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpRailBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMCBase(on root: SCNNode) {
        if root.childNode(withName: "htFMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpRailBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpRailBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpRailBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
