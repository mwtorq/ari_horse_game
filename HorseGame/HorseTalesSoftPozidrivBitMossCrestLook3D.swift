import SceneKit
import UIKit

/// Soft HT SoftPozidrivBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPozidrivBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVVBlooms(on: root)
        addCVVStems(on: root)
        addCVVLeaves(on: root)
        addCVVBees(on: root)
        addCVVDew(on: root)
        addCVVGrass(on: root)
        addCVVButterfly(on: root)
        addCVVStone(on: root)
        addCVVSoil(on: root)
        addCVVCloth(on: root)
        addCVVBase(on: root)
        addCVVShadow(on: root)
        polishSoftPozidrivBitMossCrestMaterials(on: root)
    }

    private static func addCVVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPozidrivBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVVStems(on root: SCNNode) {
        if root.childNode(withName: "htCVVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPozidrivBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPozidrivBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVVBees(on root: SCNNode) {
        if root.childNode(withName: "htCVVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPozidrivBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVVDew(on root: SCNNode) {
        if root.childNode(withName: "htCVVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPozidrivBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPozidrivBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPozidrivBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVVStone(on root: SCNNode) {
        if root.childNode(withName: "htCVVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPozidrivBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPozidrivBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPozidrivBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVVBase(on root: SCNNode) {
        if root.childNode(withName: "htCVVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPozidrivBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPozidrivBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPozidrivBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
