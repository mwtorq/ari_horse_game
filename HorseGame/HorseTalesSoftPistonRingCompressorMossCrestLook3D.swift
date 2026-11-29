import SceneKit
import UIKit

/// Soft HT SoftPistonRingCompressorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPistonRingCompressorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECXBlooms(on: root)
        addECXStems(on: root)
        addECXLeaves(on: root)
        addECXBees(on: root)
        addECXDew(on: root)
        addECXGrass(on: root)
        addECXButterfly(on: root)
        addECXStone(on: root)
        addECXSoil(on: root)
        addECXCloth(on: root)
        addECXBase(on: root)
        addECXShadow(on: root)
        polishSoftPistonRingCompressorMossCrestMaterials(on: root)
    }

    private static func addECXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPistonRingCompressorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECXStems(on root: SCNNode) {
        if root.childNode(withName: "htECXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPistonRingCompressorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPistonRingCompressorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECXBees(on root: SCNNode) {
        if root.childNode(withName: "htECXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPistonRingCompressorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECXDew(on root: SCNNode) {
        if root.childNode(withName: "htECXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPistonRingCompressorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECXGrass(on root: SCNNode) {
        if root.childNode(withName: "htECXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPistonRingCompressorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPistonRingCompressorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECXStone(on root: SCNNode) {
        if root.childNode(withName: "htECXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPistonRingCompressorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECXSoil(on root: SCNNode) {
        if root.childNode(withName: "htECXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPistonRingCompressorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECXCloth(on root: SCNNode) {
        if root.childNode(withName: "htECXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPistonRingCompressorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECXBase(on root: SCNNode) {
        if root.childNode(withName: "htECXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPistonRingCompressorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECXShadow(on root: SCNNode) {
        if root.childNode(withName: "htECXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPistonRingCompressorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPistonRingCompressorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
