import SceneKit
import UIKit

/// Soft HT SoftChicagoScrewMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChicagoScrewMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPKBlooms(on: root)
        addCPKStems(on: root)
        addCPKLeaves(on: root)
        addCPKBees(on: root)
        addCPKDew(on: root)
        addCPKGrass(on: root)
        addCPKButterfly(on: root)
        addCPKStone(on: root)
        addCPKSoil(on: root)
        addCPKCloth(on: root)
        addCPKBase(on: root)
        addCPKShadow(on: root)
        polishSoftChicagoScrewMossCrestMaterials(on: root)
    }

    private static func addCPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChicagoScrewMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPKStems(on root: SCNNode) {
        if root.childNode(withName: "htCPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChicagoScrewMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChicagoScrewMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPKBees(on root: SCNNode) {
        if root.childNode(withName: "htCPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChicagoScrewMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPKDew(on root: SCNNode) {
        if root.childNode(withName: "htCPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChicagoScrewMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChicagoScrewMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChicagoScrewMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPKStone(on root: SCNNode) {
        if root.childNode(withName: "htCPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChicagoScrewMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChicagoScrewMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChicagoScrewMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPKBase(on root: SCNNode) {
        if root.childNode(withName: "htCPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChicagoScrewMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChicagoScrewMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChicagoScrewMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
