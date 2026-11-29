import SceneKit
import UIKit

/// Soft HT SoftJockeyVestBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJockeyVestBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKUBlooms(on: root)
        addGKUStems(on: root)
        addGKULeaves(on: root)
        addGKUBees(on: root)
        addGKUDew(on: root)
        addGKUGrass(on: root)
        addGKUButterfly(on: root)
        addGKUStone(on: root)
        addGKUSoil(on: root)
        addGKUCloth(on: root)
        addGKUBase(on: root)
        addGKUShadow(on: root)
        polishSoftJockeyVestBarnMossCrestMaterials(on: root)
    }

    private static func addGKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJockeyVestBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKUStems(on root: SCNNode) {
        if root.childNode(withName: "htGKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJockeyVestBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJockeyVestBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKUBees(on root: SCNNode) {
        if root.childNode(withName: "htGKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJockeyVestBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKUDew(on root: SCNNode) {
        if root.childNode(withName: "htGKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJockeyVestBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJockeyVestBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJockeyVestBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKUStone(on root: SCNNode) {
        if root.childNode(withName: "htGKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJockeyVestBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJockeyVestBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJockeyVestBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKUBase(on root: SCNNode) {
        if root.childNode(withName: "htGKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJockeyVestBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJockeyVestBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJockeyVestBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
