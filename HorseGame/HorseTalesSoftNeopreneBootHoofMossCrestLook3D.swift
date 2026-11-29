import SceneKit
import UIKit

/// Soft HT SoftNeopreneBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeopreneBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCABlooms(on: root)
        addFCAStems(on: root)
        addFCALeaves(on: root)
        addFCABees(on: root)
        addFCADew(on: root)
        addFCAGrass(on: root)
        addFCAButterfly(on: root)
        addFCAStone(on: root)
        addFCASoil(on: root)
        addFCACloth(on: root)
        addFCABase(on: root)
        addFCAShadow(on: root)
        polishSoftNeopreneBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeopreneBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCAStems(on root: SCNNode) {
        if root.childNode(withName: "htFCAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeopreneBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeopreneBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCABees(on root: SCNNode) {
        if root.childNode(withName: "htFCABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeopreneBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCADew(on root: SCNNode) {
        if root.childNode(withName: "htFCADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeopreneBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeopreneBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeopreneBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCAStone(on root: SCNNode) {
        if root.childNode(withName: "htFCAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeopreneBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCASoil(on root: SCNNode) {
        if root.childNode(withName: "htFCASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeopreneBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCACloth(on root: SCNNode) {
        if root.childNode(withName: "htFCACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeopreneBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCABase(on root: SCNNode) {
        if root.childNode(withName: "htFCABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeopreneBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeopreneBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeopreneBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
