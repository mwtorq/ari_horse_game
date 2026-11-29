import SceneKit
import UIKit

/// Soft HT SoftJacketRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIZBlooms(on: root)
        addIIZStems(on: root)
        addIIZLeaves(on: root)
        addIIZBees(on: root)
        addIIZDew(on: root)
        addIIZGrass(on: root)
        addIIZButterfly(on: root)
        addIIZStone(on: root)
        addIIZSoil(on: root)
        addIIZCloth(on: root)
        addIIZBase(on: root)
        addIIZShadow(on: root)
        polishSoftJacketRackBarnMossCrestMaterials(on: root)
    }

    private static func addIIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIZStems(on root: SCNNode) {
        if root.childNode(withName: "htIIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIZBees(on root: SCNNode) {
        if root.childNode(withName: "htIIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIZDew(on root: SCNNode) {
        if root.childNode(withName: "htIIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIZStone(on root: SCNNode) {
        if root.childNode(withName: "htIIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIZBase(on root: SCNNode) {
        if root.childNode(withName: "htIIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
