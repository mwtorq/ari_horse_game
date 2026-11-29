import SceneKit
import UIKit

/// Soft HT SoftHeadBumperShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeadBumperShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTUBlooms(on: root)
        addFTUStems(on: root)
        addFTULeaves(on: root)
        addFTUBees(on: root)
        addFTUDew(on: root)
        addFTUGrass(on: root)
        addFTUButterfly(on: root)
        addFTUStone(on: root)
        addFTUSoil(on: root)
        addFTUCloth(on: root)
        addFTUBase(on: root)
        addFTUShadow(on: root)
        polishSoftHeadBumperShowMossCrestMaterials(on: root)
    }

    private static func addFTUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeadBumperShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTUStems(on root: SCNNode) {
        if root.childNode(withName: "htFTUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeadBumperShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeadBumperShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTUBees(on root: SCNNode) {
        if root.childNode(withName: "htFTUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeadBumperShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTUDew(on root: SCNNode) {
        if root.childNode(withName: "htFTUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeadBumperShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeadBumperShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeadBumperShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTUStone(on root: SCNNode) {
        if root.childNode(withName: "htFTUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeadBumperShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeadBumperShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeadBumperShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTUBase(on root: SCNNode) {
        if root.childNode(withName: "htFTUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeadBumperShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeadBumperShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeadBumperShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
