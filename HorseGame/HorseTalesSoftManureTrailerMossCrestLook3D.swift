import SceneKit
import UIKit

/// Soft HT SoftManureTrailerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureTrailerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYSBlooms(on: root)
        addGYSStems(on: root)
        addGYSLeaves(on: root)
        addGYSBees(on: root)
        addGYSDew(on: root)
        addGYSGrass(on: root)
        addGYSButterfly(on: root)
        addGYSStone(on: root)
        addGYSSoil(on: root)
        addGYSCloth(on: root)
        addGYSBase(on: root)
        addGYSShadow(on: root)
        polishSoftManureTrailerMossCrestMaterials(on: root)
    }

    private static func addGYSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureTrailerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYSStems(on root: SCNNode) {
        if root.childNode(withName: "htGYSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureTrailerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureTrailerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYSBees(on root: SCNNode) {
        if root.childNode(withName: "htGYSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureTrailerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYSDew(on root: SCNNode) {
        if root.childNode(withName: "htGYSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureTrailerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureTrailerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureTrailerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYSStone(on root: SCNNode) {
        if root.childNode(withName: "htGYSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureTrailerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureTrailerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureTrailerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYSBase(on root: SCNNode) {
        if root.childNode(withName: "htGYSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureTrailerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureTrailerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureTrailerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
