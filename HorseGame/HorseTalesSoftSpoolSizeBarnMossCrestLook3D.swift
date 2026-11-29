import SceneKit
import UIKit

/// Soft HT SoftSpoolSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBLBlooms(on: root)
        addKBLStems(on: root)
        addKBLLeaves(on: root)
        addKBLBees(on: root)
        addKBLDew(on: root)
        addKBLGrass(on: root)
        addKBLButterfly(on: root)
        addKBLStone(on: root)
        addKBLSoil(on: root)
        addKBLCloth(on: root)
        addKBLBase(on: root)
        addKBLShadow(on: root)
        polishSoftSpoolSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKBLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBLStems(on root: SCNNode) {
        if root.childNode(withName: "htKBLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBLBees(on root: SCNNode) {
        if root.childNode(withName: "htKBLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBLDew(on root: SCNNode) {
        if root.childNode(withName: "htKBLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBLStone(on root: SCNNode) {
        if root.childNode(withName: "htKBLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpoolSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpoolSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBLBase(on root: SCNNode) {
        if root.childNode(withName: "htKBLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpoolSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpoolSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
