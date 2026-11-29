import SceneKit
import UIKit

/// Soft HT SoftBuntingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuntingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOnfBlooms(on: root)
        addOnfStems(on: root)
        addOnfLeaves(on: root)
        addOnfBees(on: root)
        addOnfDew(on: root)
        addOnfGrass(on: root)
        addOnfButterfly(on: root)
        addOnfStone(on: root)
        addOnfSoil(on: root)
        addOnfCloth(on: root)
        addOnfBase(on: root)
        addOnfShadow(on: root)
        polishSoftBuntingMossCrestMaterials(on: root)
    }

    private static func addOnfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOnfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuntingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnfStems(on root: SCNNode) {
        if root.childNode(withName: "htOnfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuntingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOnfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOnfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuntingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOnfBees(on root: SCNNode) {
        if root.childNode(withName: "htOnfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuntingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnfDew(on root: SCNNode) {
        if root.childNode(withName: "htOnfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuntingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOnfGrass(on root: SCNNode) {
        if root.childNode(withName: "htOnfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuntingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOnfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOnfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuntingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnfStone(on root: SCNNode) {
        if root.childNode(withName: "htOnfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuntingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOnfSoil(on root: SCNNode) {
        if root.childNode(withName: "htOnfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuntingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnfCloth(on root: SCNNode) {
        if root.childNode(withName: "htOnfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuntingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnfBase(on root: SCNNode) {
        if root.childNode(withName: "htOnfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuntingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnfShadow(on root: SCNNode) {
        if root.childNode(withName: "htOnfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnfShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuntingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuntingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
