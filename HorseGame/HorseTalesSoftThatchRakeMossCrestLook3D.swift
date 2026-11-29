import SceneKit
import UIKit

/// Soft HT SoftThatchRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThatchRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLUBlooms(on: root)
        addDLUStems(on: root)
        addDLULeaves(on: root)
        addDLUBees(on: root)
        addDLUDew(on: root)
        addDLUGrass(on: root)
        addDLUButterfly(on: root)
        addDLUStone(on: root)
        addDLUSoil(on: root)
        addDLUCloth(on: root)
        addDLUBase(on: root)
        addDLUShadow(on: root)
        polishSoftThatchRakeMossCrestMaterials(on: root)
    }

    private static func addDLUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThatchRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLUStems(on root: SCNNode) {
        if root.childNode(withName: "htDLUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThatchRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThatchRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLUBees(on root: SCNNode) {
        if root.childNode(withName: "htDLUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThatchRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLUDew(on root: SCNNode) {
        if root.childNode(withName: "htDLUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThatchRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThatchRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThatchRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLUStone(on root: SCNNode) {
        if root.childNode(withName: "htDLUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThatchRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThatchRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThatchRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLUBase(on root: SCNNode) {
        if root.childNode(withName: "htDLUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThatchRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThatchRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThatchRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
