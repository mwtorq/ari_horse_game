import SceneKit
import UIKit

/// Soft HT SoftMontaubanPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMontaubanPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQKBlooms(on: root)
        addBQKStems(on: root)
        addBQKLeaves(on: root)
        addBQKBees(on: root)
        addBQKDew(on: root)
        addBQKGrass(on: root)
        addBQKButterfly(on: root)
        addBQKStone(on: root)
        addBQKSoil(on: root)
        addBQKCloth(on: root)
        addBQKBase(on: root)
        addBQKShadow(on: root)
        polishSoftMontaubanPigeonMossCrestMaterials(on: root)
    }

    private static func addBQKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMontaubanPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQKStems(on root: SCNNode) {
        if root.childNode(withName: "htBQKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMontaubanPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMontaubanPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQKBees(on root: SCNNode) {
        if root.childNode(withName: "htBQKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMontaubanPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQKDew(on root: SCNNode) {
        if root.childNode(withName: "htBQKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMontaubanPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMontaubanPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMontaubanPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQKStone(on root: SCNNode) {
        if root.childNode(withName: "htBQKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMontaubanPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMontaubanPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMontaubanPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQKBase(on root: SCNNode) {
        if root.childNode(withName: "htBQKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMontaubanPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMontaubanPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMontaubanPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
