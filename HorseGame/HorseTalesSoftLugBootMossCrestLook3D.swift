import SceneKit
import UIKit

/// Soft HT SoftLugBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLugBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKBBlooms(on: root)
        addEKBStems(on: root)
        addEKBLeaves(on: root)
        addEKBBees(on: root)
        addEKBDew(on: root)
        addEKBGrass(on: root)
        addEKBButterfly(on: root)
        addEKBStone(on: root)
        addEKBSoil(on: root)
        addEKBCloth(on: root)
        addEKBBase(on: root)
        addEKBShadow(on: root)
        polishSoftLugBootMossCrestMaterials(on: root)
    }

    private static func addEKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLugBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKBStems(on root: SCNNode) {
        if root.childNode(withName: "htEKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLugBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLugBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKBBees(on root: SCNNode) {
        if root.childNode(withName: "htEKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLugBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKBDew(on root: SCNNode) {
        if root.childNode(withName: "htEKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLugBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLugBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLugBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKBStone(on root: SCNNode) {
        if root.childNode(withName: "htEKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLugBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLugBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLugBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKBBase(on root: SCNNode) {
        if root.childNode(withName: "htEKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLugBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLugBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLugBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
