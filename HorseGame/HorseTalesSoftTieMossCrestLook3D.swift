import SceneKit
import UIKit

/// Soft HT SoftTieMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNtiBlooms(on: root)
        addNtiStems(on: root)
        addNtiLeaves(on: root)
        addNtiBees(on: root)
        addNtiDew(on: root)
        addNtiGrass(on: root)
        addNtiButterfly(on: root)
        addNtiStone(on: root)
        addNtiSoil(on: root)
        addNtiCloth(on: root)
        addNtiBase(on: root)
        addNtiShadow(on: root)
        polishSoftTieMossCrestMaterials(on: root)
    }

    private static func addNtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtiStems(on root: SCNNode) {
        if root.childNode(withName: "htNtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNtiBees(on root: SCNNode) {
        if root.childNode(withName: "htNtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtiDew(on root: SCNNode) {
        if root.childNode(withName: "htNtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htNtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtiStone(on root: SCNNode) {
        if root.childNode(withName: "htNtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htNtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htNtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtiBase(on root: SCNNode) {
        if root.childNode(withName: "htNtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htNtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
