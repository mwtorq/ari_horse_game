import SceneKit
import UIKit

/// Soft HT SoftEdgeLipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeLipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKLBlooms(on: root)
        addKKLStems(on: root)
        addKKLLeaves(on: root)
        addKKLBees(on: root)
        addKKLDew(on: root)
        addKKLGrass(on: root)
        addKKLButterfly(on: root)
        addKKLStone(on: root)
        addKKLSoil(on: root)
        addKKLCloth(on: root)
        addKKLBase(on: root)
        addKKLShadow(on: root)
        polishSoftEdgeLipBarnMossCrestMaterials(on: root)
    }

    private static func addKKLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeLipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKLStems(on root: SCNNode) {
        if root.childNode(withName: "htKKLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeLipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeLipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKLBees(on root: SCNNode) {
        if root.childNode(withName: "htKKLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeLipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKLDew(on root: SCNNode) {
        if root.childNode(withName: "htKKLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeLipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeLipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeLipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKLStone(on root: SCNNode) {
        if root.childNode(withName: "htKKLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeLipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeLipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeLipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKLBase(on root: SCNNode) {
        if root.childNode(withName: "htKKLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeLipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeLipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeLipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
