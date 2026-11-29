import SceneKit
import UIKit

/// Soft HT SoftOctaneBoosterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOctaneBoosterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDXBlooms(on: root)
        addEDXStems(on: root)
        addEDXLeaves(on: root)
        addEDXBees(on: root)
        addEDXDew(on: root)
        addEDXGrass(on: root)
        addEDXButterfly(on: root)
        addEDXStone(on: root)
        addEDXSoil(on: root)
        addEDXCloth(on: root)
        addEDXBase(on: root)
        addEDXShadow(on: root)
        polishSoftOctaneBoosterMossCrestMaterials(on: root)
    }

    private static func addEDXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOctaneBoosterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDXStems(on root: SCNNode) {
        if root.childNode(withName: "htEDXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOctaneBoosterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOctaneBoosterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDXBees(on root: SCNNode) {
        if root.childNode(withName: "htEDXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOctaneBoosterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDXDew(on root: SCNNode) {
        if root.childNode(withName: "htEDXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOctaneBoosterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOctaneBoosterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOctaneBoosterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDXStone(on root: SCNNode) {
        if root.childNode(withName: "htEDXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOctaneBoosterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOctaneBoosterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOctaneBoosterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDXBase(on root: SCNNode) {
        if root.childNode(withName: "htEDXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOctaneBoosterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOctaneBoosterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOctaneBoosterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
