import SceneKit
import UIKit

/// Soft HT SoftTongsOffsetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongsOffsetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYLBlooms(on: root)
        addEYLStems(on: root)
        addEYLLeaves(on: root)
        addEYLBees(on: root)
        addEYLDew(on: root)
        addEYLGrass(on: root)
        addEYLButterfly(on: root)
        addEYLStone(on: root)
        addEYLSoil(on: root)
        addEYLCloth(on: root)
        addEYLBase(on: root)
        addEYLShadow(on: root)
        polishSoftTongsOffsetMossCrestMaterials(on: root)
    }

    private static func addEYLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongsOffsetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYLStems(on root: SCNNode) {
        if root.childNode(withName: "htEYLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongsOffsetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongsOffsetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYLBees(on root: SCNNode) {
        if root.childNode(withName: "htEYLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongsOffsetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYLDew(on root: SCNNode) {
        if root.childNode(withName: "htEYLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongsOffsetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongsOffsetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongsOffsetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYLStone(on root: SCNNode) {
        if root.childNode(withName: "htEYLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongsOffsetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTongsOffsetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTongsOffsetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYLBase(on root: SCNNode) {
        if root.childNode(withName: "htEYLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTongsOffsetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTongsOffsetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongsOffsetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
