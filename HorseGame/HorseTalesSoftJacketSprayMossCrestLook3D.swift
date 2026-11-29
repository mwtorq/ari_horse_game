import SceneKit
import UIKit

/// Soft HT SoftJacketSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJDBlooms(on: root)
        addIJDStems(on: root)
        addIJDLeaves(on: root)
        addIJDBees(on: root)
        addIJDDew(on: root)
        addIJDGrass(on: root)
        addIJDButterfly(on: root)
        addIJDStone(on: root)
        addIJDSoil(on: root)
        addIJDCloth(on: root)
        addIJDBase(on: root)
        addIJDShadow(on: root)
        polishSoftJacketSprayMossCrestMaterials(on: root)
    }

    private static func addIJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJDStems(on root: SCNNode) {
        if root.childNode(withName: "htIJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJDBees(on root: SCNNode) {
        if root.childNode(withName: "htIJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJDDew(on root: SCNNode) {
        if root.childNode(withName: "htIJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJDStone(on root: SCNNode) {
        if root.childNode(withName: "htIJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJacketSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJacketSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJDBase(on root: SCNNode) {
        if root.childNode(withName: "htIJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJacketSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJacketSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
