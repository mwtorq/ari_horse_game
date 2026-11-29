import SceneKit
import UIKit

/// Soft HT SoftRosinweedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosinweedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRsxBlooms(on: root)
        addRsxStems(on: root)
        addRsxLeaves(on: root)
        addRsxBees(on: root)
        addRsxDew(on: root)
        addRsxGrass(on: root)
        addRsxButterfly(on: root)
        addRsxStone(on: root)
        addRsxSoil(on: root)
        addRsxCloth(on: root)
        addRsxBase(on: root)
        addRsxShadow(on: root)
        polishSoftRosinweedCrestMaterials(on: root)
    }

    private static func addRsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosinweedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsxStems(on root: SCNNode) {
        if root.childNode(withName: "htRsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosinweedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosinweedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRsxBees(on root: SCNNode) {
        if root.childNode(withName: "htRsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosinweedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsxDew(on root: SCNNode) {
        if root.childNode(withName: "htRsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosinweedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htRsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosinweedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosinweedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsxStone(on root: SCNNode) {
        if root.childNode(withName: "htRsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosinweedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htRsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosinweedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htRsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosinweedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsxBase(on root: SCNNode) {
        if root.childNode(withName: "htRsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosinweedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htRsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsxShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosinweedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosinweedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
