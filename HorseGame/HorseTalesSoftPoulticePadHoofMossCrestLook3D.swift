import SceneKit
import UIKit

/// Soft HT SoftPoulticePadHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoulticePadHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCJBlooms(on: root)
        addFCJStems(on: root)
        addFCJLeaves(on: root)
        addFCJBees(on: root)
        addFCJDew(on: root)
        addFCJGrass(on: root)
        addFCJButterfly(on: root)
        addFCJStone(on: root)
        addFCJSoil(on: root)
        addFCJCloth(on: root)
        addFCJBase(on: root)
        addFCJShadow(on: root)
        polishSoftPoulticePadHoofMossCrestMaterials(on: root)
    }

    private static func addFCJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoulticePadHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCJStems(on root: SCNNode) {
        if root.childNode(withName: "htFCJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoulticePadHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoulticePadHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCJBees(on root: SCNNode) {
        if root.childNode(withName: "htFCJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoulticePadHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCJDew(on root: SCNNode) {
        if root.childNode(withName: "htFCJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoulticePadHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoulticePadHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoulticePadHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCJStone(on root: SCNNode) {
        if root.childNode(withName: "htFCJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoulticePadHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPoulticePadHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPoulticePadHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCJBase(on root: SCNNode) {
        if root.childNode(withName: "htFCJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPoulticePadHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPoulticePadHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoulticePadHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
