import SceneKit
import UIKit

/// Soft HT SoftFloatBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFloatBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGMBlooms(on: root)
        addDGMStems(on: root)
        addDGMLeaves(on: root)
        addDGMBees(on: root)
        addDGMDew(on: root)
        addDGMGrass(on: root)
        addDGMButterfly(on: root)
        addDGMStone(on: root)
        addDGMSoil(on: root)
        addDGMCloth(on: root)
        addDGMBase(on: root)
        addDGMShadow(on: root)
        polishSoftFloatBoardMossCrestMaterials(on: root)
    }

    private static func addDGMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFloatBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGMStems(on root: SCNNode) {
        if root.childNode(withName: "htDGMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFloatBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFloatBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGMBees(on root: SCNNode) {
        if root.childNode(withName: "htDGMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFloatBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGMDew(on root: SCNNode) {
        if root.childNode(withName: "htDGMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFloatBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFloatBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFloatBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGMStone(on root: SCNNode) {
        if root.childNode(withName: "htDGMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFloatBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFloatBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFloatBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGMBase(on root: SCNNode) {
        if root.childNode(withName: "htDGMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFloatBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFloatBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFloatBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
