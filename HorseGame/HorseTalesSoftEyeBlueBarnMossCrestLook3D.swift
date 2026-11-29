import SceneKit
import UIKit

/// Soft HT SoftEyeBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKETBlooms(on: root)
        addKETStems(on: root)
        addKETLeaves(on: root)
        addKETBees(on: root)
        addKETDew(on: root)
        addKETGrass(on: root)
        addKETButterfly(on: root)
        addKETStone(on: root)
        addKETSoil(on: root)
        addKETCloth(on: root)
        addKETBase(on: root)
        addKETShadow(on: root)
        polishSoftEyeBlueBarnMossCrestMaterials(on: root)
    }

    private static func addKETBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKETBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKETStems(on root: SCNNode) {
        if root.childNode(withName: "htKETStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKETLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKETLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKETBees(on root: SCNNode) {
        if root.childNode(withName: "htKETBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKETDew(on root: SCNNode) {
        if root.childNode(withName: "htKETDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKETGrass(on root: SCNNode) {
        if root.childNode(withName: "htKETGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKETButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKETButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKETStone(on root: SCNNode) {
        if root.childNode(withName: "htKETStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKETSoil(on root: SCNNode) {
        if root.childNode(withName: "htKETSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEyeBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKETCloth(on root: SCNNode) {
        if root.childNode(withName: "htKETCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEyeBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKETBase(on root: SCNNode) {
        if root.childNode(withName: "htKETBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEyeBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKETShadow(on root: SCNNode) {
        if root.childNode(withName: "htKETShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKETShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEyeBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
