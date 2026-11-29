import SceneKit
import UIKit

/// Soft HT SoftCrossMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMtiBlooms(on: root)
        addMtiStems(on: root)
        addMtiLeaves(on: root)
        addMtiBees(on: root)
        addMtiDew(on: root)
        addMtiGrass(on: root)
        addMtiButterfly(on: root)
        addMtiStone(on: root)
        addMtiSoil(on: root)
        addMtiCloth(on: root)
        addMtiBase(on: root)
        addMtiShadow(on: root)
        polishSoftCrossMossCrestMaterials(on: root)
    }

    private static func addMtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtiStems(on root: SCNNode) {
        if root.childNode(withName: "htMtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMtiBees(on root: SCNNode) {
        if root.childNode(withName: "htMtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtiDew(on root: SCNNode) {
        if root.childNode(withName: "htMtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htMtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtiStone(on root: SCNNode) {
        if root.childNode(withName: "htMtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htMtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htMtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtiBase(on root: SCNNode) {
        if root.childNode(withName: "htMtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htMtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
