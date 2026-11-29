import SceneKit
import UIKit

/// Soft HT SoftBlackBeanRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackBeanRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADOBlooms(on: root)
        addADOStems(on: root)
        addADOLeaves(on: root)
        addADOBees(on: root)
        addADODew(on: root)
        addADOGrass(on: root)
        addADOButterfly(on: root)
        addADOStone(on: root)
        addADOSoil(on: root)
        addADOCloth(on: root)
        addADOBase(on: root)
        addADOShadow(on: root)
        polishSoftBlackBeanRowMossCrestMaterials(on: root)
    }

    private static func addADOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackBeanRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADOStems(on root: SCNNode) {
        if root.childNode(withName: "htADOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackBeanRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackBeanRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADOBees(on root: SCNNode) {
        if root.childNode(withName: "htADOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackBeanRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADODew(on root: SCNNode) {
        if root.childNode(withName: "htADODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackBeanRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADOGrass(on root: SCNNode) {
        if root.childNode(withName: "htADOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackBeanRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackBeanRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADOStone(on root: SCNNode) {
        if root.childNode(withName: "htADOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackBeanRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADOSoil(on root: SCNNode) {
        if root.childNode(withName: "htADOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlackBeanRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADOCloth(on root: SCNNode) {
        if root.childNode(withName: "htADOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlackBeanRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADOBase(on root: SCNNode) {
        if root.childNode(withName: "htADOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlackBeanRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADOShadow(on root: SCNNode) {
        if root.childNode(withName: "htADOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlackBeanRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackBeanRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
