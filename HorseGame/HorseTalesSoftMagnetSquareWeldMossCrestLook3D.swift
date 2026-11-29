import SceneKit
import UIKit

/// Soft HT SoftMagnetSquareWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagnetSquareWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJNBlooms(on: root)
        addEJNStems(on: root)
        addEJNLeaves(on: root)
        addEJNBees(on: root)
        addEJNDew(on: root)
        addEJNGrass(on: root)
        addEJNButterfly(on: root)
        addEJNStone(on: root)
        addEJNSoil(on: root)
        addEJNCloth(on: root)
        addEJNBase(on: root)
        addEJNShadow(on: root)
        polishSoftMagnetSquareWeldMossCrestMaterials(on: root)
    }

    private static func addEJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagnetSquareWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJNStems(on root: SCNNode) {
        if root.childNode(withName: "htEJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagnetSquareWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagnetSquareWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJNBees(on root: SCNNode) {
        if root.childNode(withName: "htEJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagnetSquareWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJNDew(on root: SCNNode) {
        if root.childNode(withName: "htEJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagnetSquareWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagnetSquareWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagnetSquareWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJNStone(on root: SCNNode) {
        if root.childNode(withName: "htEJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagnetSquareWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMagnetSquareWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMagnetSquareWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJNBase(on root: SCNNode) {
        if root.childNode(withName: "htEJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMagnetSquareWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMagnetSquareWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagnetSquareWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
