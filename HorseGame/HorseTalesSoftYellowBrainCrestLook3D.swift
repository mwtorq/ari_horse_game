import SceneKit
import UIKit

/// Soft HT SoftYellowBrainCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYellowBrainCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQuuBlooms(on: root)
        addQuuStems(on: root)
        addQuuLeaves(on: root)
        addQuuBees(on: root)
        addQuuDew(on: root)
        addQuuGrass(on: root)
        addQuuButterfly(on: root)
        addQuuStone(on: root)
        addQuuSoil(on: root)
        addQuuCloth(on: root)
        addQuuBase(on: root)
        addQuuShadow(on: root)
        polishSoftYellowBrainCrestMaterials(on: root)
    }

    private static func addQuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softYellowBrainCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQuuStems(on root: SCNNode) {
        if root.childNode(withName: "htQuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softYellowBrainCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softYellowBrainCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQuuBees(on root: SCNNode) {
        if root.childNode(withName: "htQuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softYellowBrainCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQuuDew(on root: SCNNode) {
        if root.childNode(withName: "htQuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softYellowBrainCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htQuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softYellowBrainCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softYellowBrainCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQuuStone(on root: SCNNode) {
        if root.childNode(withName: "htQuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softYellowBrainCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htQuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYellowBrainCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htQuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYellowBrainCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQuuBase(on root: SCNNode) {
        if root.childNode(withName: "htQuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYellowBrainCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htQuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuuShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYellowBrainCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYellowBrainCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
