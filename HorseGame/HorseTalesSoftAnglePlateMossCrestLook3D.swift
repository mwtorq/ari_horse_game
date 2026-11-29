import SceneKit
import UIKit

/// Soft HT SoftAnglePlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnglePlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFLBlooms(on: root)
        addEFLStems(on: root)
        addEFLLeaves(on: root)
        addEFLBees(on: root)
        addEFLDew(on: root)
        addEFLGrass(on: root)
        addEFLButterfly(on: root)
        addEFLStone(on: root)
        addEFLSoil(on: root)
        addEFLCloth(on: root)
        addEFLBase(on: root)
        addEFLShadow(on: root)
        polishSoftAnglePlateMossCrestMaterials(on: root)
    }

    private static func addEFLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnglePlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFLStems(on root: SCNNode) {
        if root.childNode(withName: "htEFLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnglePlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnglePlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFLBees(on root: SCNNode) {
        if root.childNode(withName: "htEFLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnglePlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFLDew(on root: SCNNode) {
        if root.childNode(withName: "htEFLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnglePlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnglePlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnglePlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFLStone(on root: SCNNode) {
        if root.childNode(withName: "htEFLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnglePlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnglePlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnglePlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFLBase(on root: SCNNode) {
        if root.childNode(withName: "htEFLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnglePlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnglePlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnglePlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
