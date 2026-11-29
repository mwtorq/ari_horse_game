import SceneKit
import UIKit

/// Soft HT SoftJumpFanBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpFanBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEUBlooms(on: root)
        addHEUStems(on: root)
        addHEULeaves(on: root)
        addHEUBees(on: root)
        addHEUDew(on: root)
        addHEUGrass(on: root)
        addHEUButterfly(on: root)
        addHEUStone(on: root)
        addHEUSoil(on: root)
        addHEUCloth(on: root)
        addHEUBase(on: root)
        addHEUShadow(on: root)
        polishSoftJumpFanBarnMossCrestMaterials(on: root)
    }

    private static func addHEUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpFanBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEUStems(on root: SCNNode) {
        if root.childNode(withName: "htHEUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpFanBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpFanBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEUBees(on root: SCNNode) {
        if root.childNode(withName: "htHEUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpFanBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEUDew(on root: SCNNode) {
        if root.childNode(withName: "htHEUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpFanBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpFanBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpFanBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEUStone(on root: SCNNode) {
        if root.childNode(withName: "htHEUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpFanBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpFanBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpFanBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEUBase(on root: SCNNode) {
        if root.childNode(withName: "htHEUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpFanBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpFanBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpFanBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
