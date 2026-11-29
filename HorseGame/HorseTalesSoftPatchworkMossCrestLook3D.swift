import SceneKit
import UIKit

/// Soft HT SoftPatchworkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPatchworkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVniBlooms(on: root)
        addVniStems(on: root)
        addVniLeaves(on: root)
        addVniBees(on: root)
        addVniDew(on: root)
        addVniGrass(on: root)
        addVniButterfly(on: root)
        addVniStone(on: root)
        addVniSoil(on: root)
        addVniCloth(on: root)
        addVniBase(on: root)
        addVniShadow(on: root)
        polishSoftPatchworkMossCrestMaterials(on: root)
    }

    private static func addVniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPatchworkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVniStems(on root: SCNNode) {
        if root.childNode(withName: "htVniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPatchworkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPatchworkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVniBees(on root: SCNNode) {
        if root.childNode(withName: "htVniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPatchworkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVniDew(on root: SCNNode) {
        if root.childNode(withName: "htVniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPatchworkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVniGrass(on root: SCNNode) {
        if root.childNode(withName: "htVniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPatchworkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPatchworkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVniStone(on root: SCNNode) {
        if root.childNode(withName: "htVniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPatchworkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVniSoil(on root: SCNNode) {
        if root.childNode(withName: "htVniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPatchworkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVniCloth(on root: SCNNode) {
        if root.childNode(withName: "htVniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPatchworkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVniBase(on root: SCNNode) {
        if root.childNode(withName: "htVniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPatchworkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVniShadow(on root: SCNNode) {
        if root.childNode(withName: "htVniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVniShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPatchworkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPatchworkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
