import SceneKit
import UIKit

/// Soft HT SoftMoldingClayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoldingClayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJJBlooms(on: root)
        addCJJStems(on: root)
        addCJJLeaves(on: root)
        addCJJBees(on: root)
        addCJJDew(on: root)
        addCJJGrass(on: root)
        addCJJButterfly(on: root)
        addCJJStone(on: root)
        addCJJSoil(on: root)
        addCJJCloth(on: root)
        addCJJBase(on: root)
        addCJJShadow(on: root)
        polishSoftMoldingClayMossCrestMaterials(on: root)
    }

    private static func addCJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoldingClayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJJStems(on root: SCNNode) {
        if root.childNode(withName: "htCJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoldingClayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoldingClayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJJBees(on root: SCNNode) {
        if root.childNode(withName: "htCJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoldingClayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJJDew(on root: SCNNode) {
        if root.childNode(withName: "htCJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoldingClayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoldingClayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoldingClayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJJStone(on root: SCNNode) {
        if root.childNode(withName: "htCJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoldingClayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMoldingClayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMoldingClayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJJBase(on root: SCNNode) {
        if root.childNode(withName: "htCJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMoldingClayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMoldingClayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoldingClayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
