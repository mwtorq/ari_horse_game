import SceneKit
import UIKit

/// Soft HT SoftBootLegBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTIBlooms(on: root)
        addHTIStems(on: root)
        addHTILeaves(on: root)
        addHTIBees(on: root)
        addHTIDew(on: root)
        addHTIGrass(on: root)
        addHTIButterfly(on: root)
        addHTIStone(on: root)
        addHTISoil(on: root)
        addHTICloth(on: root)
        addHTIBase(on: root)
        addHTIShadow(on: root)
        polishSoftBootLegBagMossCrestMaterials(on: root)
    }

    private static func addHTIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTIStems(on root: SCNNode) {
        if root.childNode(withName: "htHTIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTIBees(on root: SCNNode) {
        if root.childNode(withName: "htHTIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTIDew(on root: SCNNode) {
        if root.childNode(withName: "htHTIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTIStone(on root: SCNNode) {
        if root.childNode(withName: "htHTIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTISoil(on root: SCNNode) {
        if root.childNode(withName: "htHTISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTICloth(on root: SCNNode) {
        if root.childNode(withName: "htHTICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTIBase(on root: SCNNode) {
        if root.childNode(withName: "htHTIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
