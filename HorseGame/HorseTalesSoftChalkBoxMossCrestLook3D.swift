import SceneKit
import UIKit

/// Soft HT SoftChalkBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChalkBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWtiBlooms(on: root)
        addWtiStems(on: root)
        addWtiLeaves(on: root)
        addWtiBees(on: root)
        addWtiDew(on: root)
        addWtiGrass(on: root)
        addWtiButterfly(on: root)
        addWtiStone(on: root)
        addWtiSoil(on: root)
        addWtiCloth(on: root)
        addWtiBase(on: root)
        addWtiShadow(on: root)
        polishSoftChalkBoxMossCrestMaterials(on: root)
    }

    private static func addWtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChalkBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWtiStems(on root: SCNNode) {
        if root.childNode(withName: "htWtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChalkBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChalkBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWtiBees(on root: SCNNode) {
        if root.childNode(withName: "htWtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChalkBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWtiDew(on root: SCNNode) {
        if root.childNode(withName: "htWtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChalkBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChalkBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChalkBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWtiStone(on root: SCNNode) {
        if root.childNode(withName: "htWtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChalkBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChalkBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChalkBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWtiBase(on root: SCNNode) {
        if root.childNode(withName: "htWtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChalkBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChalkBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChalkBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
