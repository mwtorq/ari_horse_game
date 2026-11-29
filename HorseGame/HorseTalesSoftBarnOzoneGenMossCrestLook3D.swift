import SceneKit
import UIKit

/// Soft HT SoftBarnOzoneGenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnOzoneGenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQHBlooms(on: root)
        addGQHStems(on: root)
        addGQHLeaves(on: root)
        addGQHBees(on: root)
        addGQHDew(on: root)
        addGQHGrass(on: root)
        addGQHButterfly(on: root)
        addGQHStone(on: root)
        addGQHSoil(on: root)
        addGQHCloth(on: root)
        addGQHBase(on: root)
        addGQHShadow(on: root)
        polishSoftBarnOzoneGenMossCrestMaterials(on: root)
    }

    private static func addGQHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnOzoneGenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQHStems(on root: SCNNode) {
        if root.childNode(withName: "htGQHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnOzoneGenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnOzoneGenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQHBees(on root: SCNNode) {
        if root.childNode(withName: "htGQHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnOzoneGenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQHDew(on root: SCNNode) {
        if root.childNode(withName: "htGQHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnOzoneGenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnOzoneGenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnOzoneGenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQHStone(on root: SCNNode) {
        if root.childNode(withName: "htGQHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnOzoneGenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnOzoneGenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnOzoneGenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQHBase(on root: SCNNode) {
        if root.childNode(withName: "htGQHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnOzoneGenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnOzoneGenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnOzoneGenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
