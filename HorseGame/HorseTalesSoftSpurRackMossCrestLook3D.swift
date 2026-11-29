import SceneKit
import UIKit

/// Soft HT SoftSpurRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEKBlooms(on: root)
        addBEKStems(on: root)
        addBEKLeaves(on: root)
        addBEKBees(on: root)
        addBEKDew(on: root)
        addBEKGrass(on: root)
        addBEKButterfly(on: root)
        addBEKStone(on: root)
        addBEKSoil(on: root)
        addBEKCloth(on: root)
        addBEKBase(on: root)
        addBEKShadow(on: root)
        polishSoftSpurRackMossCrestMaterials(on: root)
    }

    private static func addBEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEKStems(on root: SCNNode) {
        if root.childNode(withName: "htBEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEKBees(on root: SCNNode) {
        if root.childNode(withName: "htBEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEKDew(on root: SCNNode) {
        if root.childNode(withName: "htBEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEKStone(on root: SCNNode) {
        if root.childNode(withName: "htBEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEKBase(on root: SCNNode) {
        if root.childNode(withName: "htBEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
