import SceneKit
import UIKit

/// Soft HT SoftCobaltBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCobaltBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEERBlooms(on: root)
        addEERStems(on: root)
        addEERLeaves(on: root)
        addEERBees(on: root)
        addEERDew(on: root)
        addEERGrass(on: root)
        addEERButterfly(on: root)
        addEERStone(on: root)
        addEERSoil(on: root)
        addEERCloth(on: root)
        addEERBase(on: root)
        addEERShadow(on: root)
        polishSoftCobaltBitMossCrestMaterials(on: root)
    }

    private static func addEERBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEERBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCobaltBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEERStems(on root: SCNNode) {
        if root.childNode(withName: "htEERStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCobaltBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEERLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEERLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCobaltBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEERBees(on root: SCNNode) {
        if root.childNode(withName: "htEERBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCobaltBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEERDew(on root: SCNNode) {
        if root.childNode(withName: "htEERDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCobaltBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEERGrass(on root: SCNNode) {
        if root.childNode(withName: "htEERGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCobaltBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEERButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEERButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCobaltBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEERStone(on root: SCNNode) {
        if root.childNode(withName: "htEERStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCobaltBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEERSoil(on root: SCNNode) {
        if root.childNode(withName: "htEERSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCobaltBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEERCloth(on root: SCNNode) {
        if root.childNode(withName: "htEERCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCobaltBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEERBase(on root: SCNNode) {
        if root.childNode(withName: "htEERBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCobaltBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEERShadow(on root: SCNNode) {
        if root.childNode(withName: "htEERShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEERShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCobaltBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCobaltBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
