import SceneKit
import UIKit

/// Soft HT SoftShippingBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShippingBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBOBlooms(on: root)
        addFBOStems(on: root)
        addFBOLeaves(on: root)
        addFBOBees(on: root)
        addFBODew(on: root)
        addFBOGrass(on: root)
        addFBOButterfly(on: root)
        addFBOStone(on: root)
        addFBOSoil(on: root)
        addFBOCloth(on: root)
        addFBOBase(on: root)
        addFBOShadow(on: root)
        polishSoftShippingBootHoofMossCrestMaterials(on: root)
    }

    private static func addFBOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShippingBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBOStems(on root: SCNNode) {
        if root.childNode(withName: "htFBOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShippingBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShippingBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBOBees(on root: SCNNode) {
        if root.childNode(withName: "htFBOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShippingBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBODew(on root: SCNNode) {
        if root.childNode(withName: "htFBODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShippingBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShippingBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShippingBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBOStone(on root: SCNNode) {
        if root.childNode(withName: "htFBOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShippingBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShippingBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShippingBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBOBase(on root: SCNNode) {
        if root.childNode(withName: "htFBOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShippingBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShippingBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShippingBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
