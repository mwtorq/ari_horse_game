import SceneKit
import UIKit

/// Soft HT SoftShippingHalterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShippingHalterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZLBlooms(on: root)
        addFZLStems(on: root)
        addFZLLeaves(on: root)
        addFZLBees(on: root)
        addFZLDew(on: root)
        addFZLGrass(on: root)
        addFZLButterfly(on: root)
        addFZLStone(on: root)
        addFZLSoil(on: root)
        addFZLCloth(on: root)
        addFZLBase(on: root)
        addFZLShadow(on: root)
        polishSoftShippingHalterMossCrestMaterials(on: root)
    }

    private static func addFZLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShippingHalterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZLStems(on root: SCNNode) {
        if root.childNode(withName: "htFZLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShippingHalterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShippingHalterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZLBees(on root: SCNNode) {
        if root.childNode(withName: "htFZLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShippingHalterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZLDew(on root: SCNNode) {
        if root.childNode(withName: "htFZLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShippingHalterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShippingHalterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShippingHalterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZLStone(on root: SCNNode) {
        if root.childNode(withName: "htFZLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShippingHalterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShippingHalterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShippingHalterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZLBase(on root: SCNNode) {
        if root.childNode(withName: "htFZLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShippingHalterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShippingHalterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShippingHalterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
