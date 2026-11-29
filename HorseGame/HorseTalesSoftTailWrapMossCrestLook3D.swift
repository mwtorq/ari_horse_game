import SceneKit
import UIKit

/// Soft HT SoftTailWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTbfBlooms(on: root)
        addTbfStems(on: root)
        addTbfLeaves(on: root)
        addTbfBees(on: root)
        addTbfDew(on: root)
        addTbfGrass(on: root)
        addTbfButterfly(on: root)
        addTbfStone(on: root)
        addTbfSoil(on: root)
        addTbfCloth(on: root)
        addTbfBase(on: root)
        addTbfShadow(on: root)
        polishSoftTailWrapMossCrestMaterials(on: root)
    }

    private static func addTbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbfStems(on root: SCNNode) {
        if root.childNode(withName: "htTbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTbfBees(on root: SCNNode) {
        if root.childNode(withName: "htTbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbfDew(on root: SCNNode) {
        if root.childNode(withName: "htTbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htTbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbfStone(on root: SCNNode) {
        if root.childNode(withName: "htTbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htTbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTailWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htTbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTailWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbfBase(on root: SCNNode) {
        if root.childNode(withName: "htTbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTailWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htTbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbfShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTailWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
