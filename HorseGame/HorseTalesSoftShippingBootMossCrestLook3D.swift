import SceneKit
import UIKit

/// Soft HT SoftShippingBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShippingBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUEBlooms(on: root)
        addAUEStems(on: root)
        addAUELeaves(on: root)
        addAUEBees(on: root)
        addAUEDew(on: root)
        addAUEGrass(on: root)
        addAUEButterfly(on: root)
        addAUEStone(on: root)
        addAUESoil(on: root)
        addAUECloth(on: root)
        addAUEBase(on: root)
        addAUEShadow(on: root)
        polishSoftShippingBootMossCrestMaterials(on: root)
    }

    private static func addAUEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShippingBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUEStems(on root: SCNNode) {
        if root.childNode(withName: "htAUEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShippingBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShippingBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUEBees(on root: SCNNode) {
        if root.childNode(withName: "htAUEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShippingBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUEDew(on root: SCNNode) {
        if root.childNode(withName: "htAUEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShippingBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShippingBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShippingBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUEStone(on root: SCNNode) {
        if root.childNode(withName: "htAUEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShippingBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUESoil(on root: SCNNode) {
        if root.childNode(withName: "htAUESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShippingBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUECloth(on root: SCNNode) {
        if root.childNode(withName: "htAUECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShippingBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUEBase(on root: SCNNode) {
        if root.childNode(withName: "htAUEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShippingBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShippingBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShippingBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
