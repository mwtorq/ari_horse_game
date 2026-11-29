import SceneKit
import UIKit

/// Soft HT SoftSpoolFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBYBlooms(on: root)
        addKBYStems(on: root)
        addKBYLeaves(on: root)
        addKBYBees(on: root)
        addKBYDew(on: root)
        addKBYGrass(on: root)
        addKBYButterfly(on: root)
        addKBYStone(on: root)
        addKBYSoil(on: root)
        addKBYCloth(on: root)
        addKBYBase(on: root)
        addKBYShadow(on: root)
        polishSoftSpoolFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKBYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBYStems(on root: SCNNode) {
        if root.childNode(withName: "htKBYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBYBees(on root: SCNNode) {
        if root.childNode(withName: "htKBYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBYDew(on root: SCNNode) {
        if root.childNode(withName: "htKBYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBYStone(on root: SCNNode) {
        if root.childNode(withName: "htKBYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBYBase(on root: SCNNode) {
        if root.childNode(withName: "htKBYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
