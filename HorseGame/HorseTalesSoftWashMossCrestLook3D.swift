import SceneKit
import UIKit

/// Soft HT SoftWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLtiBlooms(on: root)
        addLtiStems(on: root)
        addLtiLeaves(on: root)
        addLtiBees(on: root)
        addLtiDew(on: root)
        addLtiGrass(on: root)
        addLtiButterfly(on: root)
        addLtiStone(on: root)
        addLtiSoil(on: root)
        addLtiCloth(on: root)
        addLtiBase(on: root)
        addLtiShadow(on: root)
        polishSoftWashMossCrestMaterials(on: root)
    }

    private static func addLtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtiStems(on root: SCNNode) {
        if root.childNode(withName: "htLtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLtiBees(on root: SCNNode) {
        if root.childNode(withName: "htLtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtiDew(on root: SCNNode) {
        if root.childNode(withName: "htLtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htLtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtiStone(on root: SCNNode) {
        if root.childNode(withName: "htLtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htLtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htLtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtiBase(on root: SCNNode) {
        if root.childNode(withName: "htLtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htLtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
