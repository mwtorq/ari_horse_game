import SceneKit
import UIKit

/// Soft HT SoftPortableGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortableGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVHBlooms(on: root)
        addFVHStems(on: root)
        addFVHLeaves(on: root)
        addFVHBees(on: root)
        addFVHDew(on: root)
        addFVHGrass(on: root)
        addFVHButterfly(on: root)
        addFVHStone(on: root)
        addFVHSoil(on: root)
        addFVHCloth(on: root)
        addFVHBase(on: root)
        addFVHShadow(on: root)
        polishSoftPortableGateBarnMossCrestMaterials(on: root)
    }

    private static func addFVHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortableGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVHStems(on root: SCNNode) {
        if root.childNode(withName: "htFVHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortableGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortableGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVHBees(on root: SCNNode) {
        if root.childNode(withName: "htFVHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortableGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVHDew(on root: SCNNode) {
        if root.childNode(withName: "htFVHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortableGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortableGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortableGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVHStone(on root: SCNNode) {
        if root.childNode(withName: "htFVHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortableGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPortableGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPortableGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVHBase(on root: SCNNode) {
        if root.childNode(withName: "htFVHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPortableGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPortableGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortableGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
