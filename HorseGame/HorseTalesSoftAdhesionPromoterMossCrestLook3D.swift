import SceneKit
import UIKit

/// Soft HT SoftAdhesionPromoterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAdhesionPromoterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOZBlooms(on: root)
        addEOZStems(on: root)
        addEOZLeaves(on: root)
        addEOZBees(on: root)
        addEOZDew(on: root)
        addEOZGrass(on: root)
        addEOZButterfly(on: root)
        addEOZStone(on: root)
        addEOZSoil(on: root)
        addEOZCloth(on: root)
        addEOZBase(on: root)
        addEOZShadow(on: root)
        polishSoftAdhesionPromoterMossCrestMaterials(on: root)
    }

    private static func addEOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAdhesionPromoterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOZStems(on root: SCNNode) {
        if root.childNode(withName: "htEOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAdhesionPromoterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAdhesionPromoterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOZBees(on root: SCNNode) {
        if root.childNode(withName: "htEOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAdhesionPromoterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOZDew(on root: SCNNode) {
        if root.childNode(withName: "htEOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAdhesionPromoterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAdhesionPromoterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAdhesionPromoterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOZStone(on root: SCNNode) {
        if root.childNode(withName: "htEOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAdhesionPromoterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAdhesionPromoterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAdhesionPromoterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOZBase(on root: SCNNode) {
        if root.childNode(withName: "htEOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAdhesionPromoterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAdhesionPromoterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAdhesionPromoterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
