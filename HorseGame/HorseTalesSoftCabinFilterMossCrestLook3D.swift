import SceneKit
import UIKit

/// Soft HT SoftCabinFilterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCabinFilterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQYBlooms(on: root)
        addCQYStems(on: root)
        addCQYLeaves(on: root)
        addCQYBees(on: root)
        addCQYDew(on: root)
        addCQYGrass(on: root)
        addCQYButterfly(on: root)
        addCQYStone(on: root)
        addCQYSoil(on: root)
        addCQYCloth(on: root)
        addCQYBase(on: root)
        addCQYShadow(on: root)
        polishSoftCabinFilterMossCrestMaterials(on: root)
    }

    private static func addCQYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCabinFilterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQYStems(on root: SCNNode) {
        if root.childNode(withName: "htCQYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCabinFilterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCabinFilterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQYBees(on root: SCNNode) {
        if root.childNode(withName: "htCQYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCabinFilterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQYDew(on root: SCNNode) {
        if root.childNode(withName: "htCQYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCabinFilterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCabinFilterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCabinFilterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQYStone(on root: SCNNode) {
        if root.childNode(withName: "htCQYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCabinFilterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCabinFilterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCabinFilterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQYBase(on root: SCNNode) {
        if root.childNode(withName: "htCQYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCabinFilterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCabinFilterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCabinFilterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
