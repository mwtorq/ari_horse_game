import SceneKit
import UIKit

/// Soft HT SoftStableBoilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableBoilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSKBlooms(on: root)
        addGSKStems(on: root)
        addGSKLeaves(on: root)
        addGSKBees(on: root)
        addGSKDew(on: root)
        addGSKGrass(on: root)
        addGSKButterfly(on: root)
        addGSKStone(on: root)
        addGSKSoil(on: root)
        addGSKCloth(on: root)
        addGSKBase(on: root)
        addGSKShadow(on: root)
        polishSoftStableBoilMossCrestMaterials(on: root)
    }

    private static func addGSKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableBoilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSKStems(on root: SCNNode) {
        if root.childNode(withName: "htGSKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableBoilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableBoilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSKBees(on root: SCNNode) {
        if root.childNode(withName: "htGSKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableBoilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSKDew(on root: SCNNode) {
        if root.childNode(withName: "htGSKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableBoilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableBoilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableBoilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSKStone(on root: SCNNode) {
        if root.childNode(withName: "htGSKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableBoilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableBoilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableBoilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSKBase(on root: SCNNode) {
        if root.childNode(withName: "htGSKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableBoilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableBoilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableBoilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
