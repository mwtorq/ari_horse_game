import SceneKit
import UIKit

/// Soft HT SoftThrushStopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThrushStopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJCBlooms(on: root)
        addCJCStems(on: root)
        addCJCLeaves(on: root)
        addCJCBees(on: root)
        addCJCDew(on: root)
        addCJCGrass(on: root)
        addCJCButterfly(on: root)
        addCJCStone(on: root)
        addCJCSoil(on: root)
        addCJCCloth(on: root)
        addCJCBase(on: root)
        addCJCShadow(on: root)
        polishSoftThrushStopMossCrestMaterials(on: root)
    }

    private static func addCJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softThrushStopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJCStems(on root: SCNNode) {
        if root.childNode(withName: "htCJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softThrushStopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softThrushStopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJCBees(on root: SCNNode) {
        if root.childNode(withName: "htCJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softThrushStopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJCDew(on root: SCNNode) {
        if root.childNode(withName: "htCJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softThrushStopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softThrushStopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softThrushStopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJCStone(on root: SCNNode) {
        if root.childNode(withName: "htCJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softThrushStopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThrushStopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThrushStopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJCBase(on root: SCNNode) {
        if root.childNode(withName: "htCJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThrushStopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThrushStopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThrushStopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
