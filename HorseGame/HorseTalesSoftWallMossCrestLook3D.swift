import SceneKit
import UIKit

/// Soft HT SoftWallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWamBlooms(on: root)
        addWamStems(on: root)
        addWamLeaves(on: root)
        addWamBees(on: root)
        addWamDew(on: root)
        addWamGrass(on: root)
        addWamButterfly(on: root)
        addWamStone(on: root)
        addWamSoil(on: root)
        addWamCloth(on: root)
        addWamBase(on: root)
        addWamShadow(on: root)
        polishSoftWallMossCrestMaterials(on: root)
    }

    private static func addWamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWamStems(on root: SCNNode) {
        if root.childNode(withName: "htWamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWamBees(on root: SCNNode) {
        if root.childNode(withName: "htWamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWamDew(on root: SCNNode) {
        if root.childNode(withName: "htWamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWamGrass(on root: SCNNode) {
        if root.childNode(withName: "htWamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWamStone(on root: SCNNode) {
        if root.childNode(withName: "htWamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWamSoil(on root: SCNNode) {
        if root.childNode(withName: "htWamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWamCloth(on root: SCNNode) {
        if root.childNode(withName: "htWamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWamBase(on root: SCNNode) {
        if root.childNode(withName: "htWamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWamShadow(on root: SCNNode) {
        if root.childNode(withName: "htWamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWamShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
