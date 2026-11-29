import SceneKit
import UIKit

/// Soft HT SoftTrailerWindowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerWindowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUHBlooms(on: root)
        addFUHStems(on: root)
        addFUHLeaves(on: root)
        addFUHBees(on: root)
        addFUHDew(on: root)
        addFUHGrass(on: root)
        addFUHButterfly(on: root)
        addFUHStone(on: root)
        addFUHSoil(on: root)
        addFUHCloth(on: root)
        addFUHBase(on: root)
        addFUHShadow(on: root)
        polishSoftTrailerWindowBarnMossCrestMaterials(on: root)
    }

    private static func addFUHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerWindowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUHStems(on root: SCNNode) {
        if root.childNode(withName: "htFUHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerWindowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerWindowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUHBees(on root: SCNNode) {
        if root.childNode(withName: "htFUHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerWindowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUHDew(on root: SCNNode) {
        if root.childNode(withName: "htFUHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerWindowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerWindowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerWindowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUHStone(on root: SCNNode) {
        if root.childNode(withName: "htFUHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerWindowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerWindowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerWindowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUHBase(on root: SCNNode) {
        if root.childNode(withName: "htFUHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerWindowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerWindowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerWindowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
