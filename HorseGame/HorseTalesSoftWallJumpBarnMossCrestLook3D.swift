import SceneKit
import UIKit

/// Soft HT SoftWallJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWallJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMEBlooms(on: root)
        addFMEStems(on: root)
        addFMELeaves(on: root)
        addFMEBees(on: root)
        addFMEDew(on: root)
        addFMEGrass(on: root)
        addFMEButterfly(on: root)
        addFMEStone(on: root)
        addFMESoil(on: root)
        addFMECloth(on: root)
        addFMEBase(on: root)
        addFMEShadow(on: root)
        polishSoftWallJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWallJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMEStems(on root: SCNNode) {
        if root.childNode(withName: "htFMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWallJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWallJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMEBees(on root: SCNNode) {
        if root.childNode(withName: "htFMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWallJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMEDew(on root: SCNNode) {
        if root.childNode(withName: "htFMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWallJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWallJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWallJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMEStone(on root: SCNNode) {
        if root.childNode(withName: "htFMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWallJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMESoil(on root: SCNNode) {
        if root.childNode(withName: "htFMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWallJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMECloth(on root: SCNNode) {
        if root.childNode(withName: "htFMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWallJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMEBase(on root: SCNNode) {
        if root.childNode(withName: "htFMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWallJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWallJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWallJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
