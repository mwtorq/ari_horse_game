import SceneKit
import UIKit

/// Soft HT SoftGClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUQBlooms(on: root)
        addCUQStems(on: root)
        addCUQLeaves(on: root)
        addCUQBees(on: root)
        addCUQDew(on: root)
        addCUQGrass(on: root)
        addCUQButterfly(on: root)
        addCUQStone(on: root)
        addCUQSoil(on: root)
        addCUQCloth(on: root)
        addCUQBase(on: root)
        addCUQShadow(on: root)
        polishSoftGClampMossCrestMaterials(on: root)
    }

    private static func addCUQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUQStems(on root: SCNNode) {
        if root.childNode(withName: "htCUQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUQBees(on root: SCNNode) {
        if root.childNode(withName: "htCUQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUQDew(on root: SCNNode) {
        if root.childNode(withName: "htCUQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUQStone(on root: SCNNode) {
        if root.childNode(withName: "htCUQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUQBase(on root: SCNNode) {
        if root.childNode(withName: "htCUQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
