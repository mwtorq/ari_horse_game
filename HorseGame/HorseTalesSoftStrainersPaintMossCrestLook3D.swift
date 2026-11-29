import SceneKit
import UIKit

/// Soft HT SoftStrainersPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrainersPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPOBlooms(on: root)
        addEPOStems(on: root)
        addEPOLeaves(on: root)
        addEPOBees(on: root)
        addEPODew(on: root)
        addEPOGrass(on: root)
        addEPOButterfly(on: root)
        addEPOStone(on: root)
        addEPOSoil(on: root)
        addEPOCloth(on: root)
        addEPOBase(on: root)
        addEPOShadow(on: root)
        polishSoftStrainersPaintMossCrestMaterials(on: root)
    }

    private static func addEPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrainersPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPOStems(on root: SCNNode) {
        if root.childNode(withName: "htEPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrainersPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrainersPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPOBees(on root: SCNNode) {
        if root.childNode(withName: "htEPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrainersPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPODew(on root: SCNNode) {
        if root.childNode(withName: "htEPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrainersPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrainersPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrainersPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPOStone(on root: SCNNode) {
        if root.childNode(withName: "htEPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrainersPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrainersPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrainersPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPOBase(on root: SCNNode) {
        if root.childNode(withName: "htEPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrainersPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrainersPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrainersPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
