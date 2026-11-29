import SceneKit
import UIKit

/// Soft HT SoftAisleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAisleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKtiBlooms(on: root)
        addKtiStems(on: root)
        addKtiLeaves(on: root)
        addKtiBees(on: root)
        addKtiDew(on: root)
        addKtiGrass(on: root)
        addKtiButterfly(on: root)
        addKtiStone(on: root)
        addKtiSoil(on: root)
        addKtiCloth(on: root)
        addKtiBase(on: root)
        addKtiShadow(on: root)
        polishSoftAisleMossCrestMaterials(on: root)
    }

    private static func addKtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAisleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtiStems(on root: SCNNode) {
        if root.childNode(withName: "htKtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAisleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAisleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKtiBees(on root: SCNNode) {
        if root.childNode(withName: "htKtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAisleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtiDew(on root: SCNNode) {
        if root.childNode(withName: "htKtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAisleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htKtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAisleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAisleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtiStone(on root: SCNNode) {
        if root.childNode(withName: "htKtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAisleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htKtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAisleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htKtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAisleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtiBase(on root: SCNNode) {
        if root.childNode(withName: "htKtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAisleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htKtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAisleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAisleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
