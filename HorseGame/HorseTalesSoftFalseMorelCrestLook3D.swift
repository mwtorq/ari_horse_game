import SceneKit
import UIKit

/// Soft HT SoftFalseMorelCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFalseMorelCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIuuBlooms(on: root)
        addIuuStems(on: root)
        addIuuLeaves(on: root)
        addIuuBees(on: root)
        addIuuDew(on: root)
        addIuuGrass(on: root)
        addIuuButterfly(on: root)
        addIuuStone(on: root)
        addIuuSoil(on: root)
        addIuuCloth(on: root)
        addIuuBase(on: root)
        addIuuShadow(on: root)
        polishSoftFalseMorelCrestMaterials(on: root)
    }

    private static func addIuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFalseMorelCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIuuStems(on root: SCNNode) {
        if root.childNode(withName: "htIuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFalseMorelCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFalseMorelCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIuuBees(on root: SCNNode) {
        if root.childNode(withName: "htIuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFalseMorelCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIuuDew(on root: SCNNode) {
        if root.childNode(withName: "htIuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFalseMorelCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htIuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFalseMorelCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFalseMorelCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIuuStone(on root: SCNNode) {
        if root.childNode(withName: "htIuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFalseMorelCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htIuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseMorelCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htIuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseMorelCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIuuBase(on root: SCNNode) {
        if root.childNode(withName: "htIuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseMorelCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htIuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIuuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseMorelCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFalseMorelCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
