import SceneKit
import UIKit

/// Soft HT SoftIcelandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIcelandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIcfBlooms(on: root)
        addIcfStems(on: root)
        addIcfLeaves(on: root)
        addIcfBees(on: root)
        addIcfDew(on: root)
        addIcfGrass(on: root)
        addIcfButterfly(on: root)
        addIcfStone(on: root)
        addIcfSoil(on: root)
        addIcfCloth(on: root)
        addIcfBase(on: root)
        addIcfShadow(on: root)
        polishSoftIcelandMossCrestMaterials(on: root)
    }

    private static func addIcfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIcfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softIcelandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIcfStems(on root: SCNNode) {
        if root.childNode(withName: "htIcfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softIcelandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIcfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIcfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softIcelandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIcfBees(on root: SCNNode) {
        if root.childNode(withName: "htIcfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softIcelandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIcfDew(on root: SCNNode) {
        if root.childNode(withName: "htIcfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softIcelandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIcfGrass(on root: SCNNode) {
        if root.childNode(withName: "htIcfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softIcelandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIcfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIcfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softIcelandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIcfStone(on root: SCNNode) {
        if root.childNode(withName: "htIcfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softIcelandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIcfSoil(on root: SCNNode) {
        if root.childNode(withName: "htIcfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIcelandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIcfCloth(on root: SCNNode) {
        if root.childNode(withName: "htIcfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIcelandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIcfBase(on root: SCNNode) {
        if root.childNode(withName: "htIcfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIcelandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIcfShadow(on root: SCNNode) {
        if root.childNode(withName: "htIcfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcfShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIcelandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIcelandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
