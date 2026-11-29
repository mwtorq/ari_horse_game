import SceneKit
import UIKit

/// Soft HT SoftLeadplantBloomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadplantBloomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXhwBlooms(on: root)
        addXhwStems(on: root)
        addXhwLeaves(on: root)
        addXhwBees(on: root)
        addXhwDew(on: root)
        addXhwGrass(on: root)
        addXhwButterfly(on: root)
        addXhwStone(on: root)
        addXhwSoil(on: root)
        addXhwCloth(on: root)
        addXhwBase(on: root)
        addXhwShadow(on: root)
        polishSoftLeadplantBloomMossCrestMaterials(on: root)
    }

    private static func addXhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadplantBloomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXhwStems(on root: SCNNode) {
        if root.childNode(withName: "htXhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadplantBloomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadplantBloomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXhwBees(on root: SCNNode) {
        if root.childNode(withName: "htXhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadplantBloomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXhwDew(on root: SCNNode) {
        if root.childNode(withName: "htXhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadplantBloomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htXhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadplantBloomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadplantBloomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXhwStone(on root: SCNNode) {
        if root.childNode(withName: "htXhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadplantBloomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htXhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeadplantBloomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htXhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeadplantBloomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXhwBase(on root: SCNNode) {
        if root.childNode(withName: "htXhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeadplantBloomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htXhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeadplantBloomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadplantBloomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
