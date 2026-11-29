import SceneKit
import UIKit

/// Soft HT SoftWeedBarrierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeedBarrierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOCBlooms(on: root)
        addDOCStems(on: root)
        addDOCLeaves(on: root)
        addDOCBees(on: root)
        addDOCDew(on: root)
        addDOCGrass(on: root)
        addDOCButterfly(on: root)
        addDOCStone(on: root)
        addDOCSoil(on: root)
        addDOCCloth(on: root)
        addDOCBase(on: root)
        addDOCShadow(on: root)
        polishSoftWeedBarrierMossCrestMaterials(on: root)
    }

    private static func addDOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeedBarrierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOCStems(on root: SCNNode) {
        if root.childNode(withName: "htDOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeedBarrierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeedBarrierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOCBees(on root: SCNNode) {
        if root.childNode(withName: "htDOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeedBarrierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOCDew(on root: SCNNode) {
        if root.childNode(withName: "htDOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeedBarrierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeedBarrierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeedBarrierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOCStone(on root: SCNNode) {
        if root.childNode(withName: "htDOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeedBarrierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeedBarrierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeedBarrierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOCBase(on root: SCNNode) {
        if root.childNode(withName: "htDOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeedBarrierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeedBarrierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeedBarrierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
