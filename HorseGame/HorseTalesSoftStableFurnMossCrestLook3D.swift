import SceneKit
import UIKit

/// Soft HT SoftStableFurnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableFurnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSLBlooms(on: root)
        addGSLStems(on: root)
        addGSLLeaves(on: root)
        addGSLBees(on: root)
        addGSLDew(on: root)
        addGSLGrass(on: root)
        addGSLButterfly(on: root)
        addGSLStone(on: root)
        addGSLSoil(on: root)
        addGSLCloth(on: root)
        addGSLBase(on: root)
        addGSLShadow(on: root)
        polishSoftStableFurnMossCrestMaterials(on: root)
    }

    private static func addGSLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableFurnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSLStems(on root: SCNNode) {
        if root.childNode(withName: "htGSLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableFurnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableFurnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSLBees(on root: SCNNode) {
        if root.childNode(withName: "htGSLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableFurnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSLDew(on root: SCNNode) {
        if root.childNode(withName: "htGSLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableFurnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableFurnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableFurnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSLStone(on root: SCNNode) {
        if root.childNode(withName: "htGSLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableFurnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableFurnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableFurnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSLBase(on root: SCNNode) {
        if root.childNode(withName: "htGSLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableFurnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableFurnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableFurnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
