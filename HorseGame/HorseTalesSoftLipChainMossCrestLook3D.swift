import SceneKit
import UIKit

/// Soft HT SoftLipChainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipChainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNCBlooms(on: root)
        addCNCStems(on: root)
        addCNCLeaves(on: root)
        addCNCBees(on: root)
        addCNCDew(on: root)
        addCNCGrass(on: root)
        addCNCButterfly(on: root)
        addCNCStone(on: root)
        addCNCSoil(on: root)
        addCNCCloth(on: root)
        addCNCBase(on: root)
        addCNCShadow(on: root)
        polishSoftLipChainMossCrestMaterials(on: root)
    }

    private static func addCNCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipChainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNCStems(on root: SCNNode) {
        if root.childNode(withName: "htCNCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipChainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipChainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNCBees(on root: SCNNode) {
        if root.childNode(withName: "htCNCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipChainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNCDew(on root: SCNNode) {
        if root.childNode(withName: "htCNCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipChainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipChainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipChainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNCStone(on root: SCNNode) {
        if root.childNode(withName: "htCNCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipChainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipChainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipChainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNCBase(on root: SCNNode) {
        if root.childNode(withName: "htCNCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipChainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipChainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipChainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
