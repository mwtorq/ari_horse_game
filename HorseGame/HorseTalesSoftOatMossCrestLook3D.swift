import SceneKit
import UIKit

/// Soft HT SoftOatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEtiBlooms(on: root)
        addEtiStems(on: root)
        addEtiLeaves(on: root)
        addEtiBees(on: root)
        addEtiDew(on: root)
        addEtiGrass(on: root)
        addEtiButterfly(on: root)
        addEtiStone(on: root)
        addEtiSoil(on: root)
        addEtiCloth(on: root)
        addEtiBase(on: root)
        addEtiShadow(on: root)
        polishSoftOatMossCrestMaterials(on: root)
    }

    private static func addEtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtiStems(on root: SCNNode) {
        if root.childNode(withName: "htEtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEtiBees(on root: SCNNode) {
        if root.childNode(withName: "htEtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtiDew(on root: SCNNode) {
        if root.childNode(withName: "htEtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtiStone(on root: SCNNode) {
        if root.childNode(withName: "htEtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtiBase(on root: SCNNode) {
        if root.childNode(withName: "htEtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
