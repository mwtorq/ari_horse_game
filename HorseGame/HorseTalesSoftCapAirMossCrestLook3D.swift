import SceneKit
import UIKit

/// Soft HT SoftCapAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMZBlooms(on: root)
        addEMZStems(on: root)
        addEMZLeaves(on: root)
        addEMZBees(on: root)
        addEMZDew(on: root)
        addEMZGrass(on: root)
        addEMZButterfly(on: root)
        addEMZStone(on: root)
        addEMZSoil(on: root)
        addEMZCloth(on: root)
        addEMZBase(on: root)
        addEMZShadow(on: root)
        polishSoftCapAirMossCrestMaterials(on: root)
    }

    private static func addEMZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMZStems(on root: SCNNode) {
        if root.childNode(withName: "htEMZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMZBees(on root: SCNNode) {
        if root.childNode(withName: "htEMZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMZDew(on root: SCNNode) {
        if root.childNode(withName: "htEMZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMZStone(on root: SCNNode) {
        if root.childNode(withName: "htEMZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMZBase(on root: SCNNode) {
        if root.childNode(withName: "htEMZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
