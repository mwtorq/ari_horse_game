import SceneKit
import UIKit

/// Soft HT SoftBerryBasketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBerryBasketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPVBlooms(on: root)
        addDPVStems(on: root)
        addDPVLeaves(on: root)
        addDPVBees(on: root)
        addDPVDew(on: root)
        addDPVGrass(on: root)
        addDPVButterfly(on: root)
        addDPVStone(on: root)
        addDPVSoil(on: root)
        addDPVCloth(on: root)
        addDPVBase(on: root)
        addDPVShadow(on: root)
        polishSoftBerryBasketMossCrestMaterials(on: root)
    }

    private static func addDPVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBerryBasketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPVStems(on root: SCNNode) {
        if root.childNode(withName: "htDPVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBerryBasketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBerryBasketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPVBees(on root: SCNNode) {
        if root.childNode(withName: "htDPVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBerryBasketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPVDew(on root: SCNNode) {
        if root.childNode(withName: "htDPVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBerryBasketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBerryBasketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBerryBasketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPVStone(on root: SCNNode) {
        if root.childNode(withName: "htDPVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBerryBasketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBerryBasketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBerryBasketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPVBase(on root: SCNNode) {
        if root.childNode(withName: "htDPVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBerryBasketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBerryBasketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBerryBasketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
