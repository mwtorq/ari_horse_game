import SceneKit
import UIKit

/// Soft HT SoftSaddleJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJWBlooms(on: root)
        addFJWStems(on: root)
        addFJWLeaves(on: root)
        addFJWBees(on: root)
        addFJWDew(on: root)
        addFJWGrass(on: root)
        addFJWButterfly(on: root)
        addFJWStone(on: root)
        addFJWSoil(on: root)
        addFJWCloth(on: root)
        addFJWBase(on: root)
        addFJWShadow(on: root)
        polishSoftSaddleJumpMossCrestMaterials(on: root)
    }

    private static func addFJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJWStems(on root: SCNNode) {
        if root.childNode(withName: "htFJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJWBees(on root: SCNNode) {
        if root.childNode(withName: "htFJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJWDew(on root: SCNNode) {
        if root.childNode(withName: "htFJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJWStone(on root: SCNNode) {
        if root.childNode(withName: "htFJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJWBase(on root: SCNNode) {
        if root.childNode(withName: "htFJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
