import SceneKit
import UIKit

/// Soft HT SoftMartingaleChainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleChainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYLBlooms(on: root)
        addHYLStems(on: root)
        addHYLLeaves(on: root)
        addHYLBees(on: root)
        addHYLDew(on: root)
        addHYLGrass(on: root)
        addHYLButterfly(on: root)
        addHYLStone(on: root)
        addHYLSoil(on: root)
        addHYLCloth(on: root)
        addHYLBase(on: root)
        addHYLShadow(on: root)
        polishSoftMartingaleChainMossCrestMaterials(on: root)
    }

    private static func addHYLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleChainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYLStems(on root: SCNNode) {
        if root.childNode(withName: "htHYLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleChainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleChainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYLBees(on root: SCNNode) {
        if root.childNode(withName: "htHYLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleChainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYLDew(on root: SCNNode) {
        if root.childNode(withName: "htHYLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleChainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleChainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleChainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYLStone(on root: SCNNode) {
        if root.childNode(withName: "htHYLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleChainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleChainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleChainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYLBase(on root: SCNNode) {
        if root.childNode(withName: "htHYLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleChainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleChainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleChainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
