import SceneKit
import UIKit

/// Soft HT SoftJuniperBerryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJuniperBerryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJckBlooms(on: root)
        addJckStems(on: root)
        addJckLeaves(on: root)
        addJckBees(on: root)
        addJckDew(on: root)
        addJckGrass(on: root)
        addJckButterfly(on: root)
        addJckStone(on: root)
        addJckSoil(on: root)
        addJckCloth(on: root)
        addJckBase(on: root)
        addJckShadow(on: root)
        polishSoftJuniperBerryMossCrestMaterials(on: root)
    }

    private static func addJckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJuniperBerryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJckStems(on root: SCNNode) {
        if root.childNode(withName: "htJckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJuniperBerryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJuniperBerryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJckBees(on root: SCNNode) {
        if root.childNode(withName: "htJckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJuniperBerryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJckDew(on root: SCNNode) {
        if root.childNode(withName: "htJckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJuniperBerryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJckGrass(on root: SCNNode) {
        if root.childNode(withName: "htJckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJuniperBerryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJuniperBerryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJckStone(on root: SCNNode) {
        if root.childNode(withName: "htJckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJuniperBerryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJckSoil(on root: SCNNode) {
        if root.childNode(withName: "htJckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJuniperBerryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJckCloth(on root: SCNNode) {
        if root.childNode(withName: "htJckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJuniperBerryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJckBase(on root: SCNNode) {
        if root.childNode(withName: "htJckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJuniperBerryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJckShadow(on root: SCNNode) {
        if root.childNode(withName: "htJckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJckShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJuniperBerryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJuniperBerryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
