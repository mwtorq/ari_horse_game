import SceneKit
import UIKit

/// Soft HT SoftCarbCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarbCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTLBlooms(on: root)
        addCTLStems(on: root)
        addCTLLeaves(on: root)
        addCTLBees(on: root)
        addCTLDew(on: root)
        addCTLGrass(on: root)
        addCTLButterfly(on: root)
        addCTLStone(on: root)
        addCTLSoil(on: root)
        addCTLCloth(on: root)
        addCTLBase(on: root)
        addCTLShadow(on: root)
        polishSoftCarbCleanerMossCrestMaterials(on: root)
    }

    private static func addCTLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarbCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTLStems(on root: SCNNode) {
        if root.childNode(withName: "htCTLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarbCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarbCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTLBees(on root: SCNNode) {
        if root.childNode(withName: "htCTLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarbCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTLDew(on root: SCNNode) {
        if root.childNode(withName: "htCTLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarbCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarbCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarbCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTLStone(on root: SCNNode) {
        if root.childNode(withName: "htCTLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarbCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarbCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarbCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTLBase(on root: SCNNode) {
        if root.childNode(withName: "htCTLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarbCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarbCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarbCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
