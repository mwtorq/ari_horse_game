import SceneKit
import UIKit

/// Soft HT SoftPipeClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPipeClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUMBlooms(on: root)
        addCUMStems(on: root)
        addCUMLeaves(on: root)
        addCUMBees(on: root)
        addCUMDew(on: root)
        addCUMGrass(on: root)
        addCUMButterfly(on: root)
        addCUMStone(on: root)
        addCUMSoil(on: root)
        addCUMCloth(on: root)
        addCUMBase(on: root)
        addCUMShadow(on: root)
        polishSoftPipeClampMossCrestMaterials(on: root)
    }

    private static func addCUMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPipeClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUMStems(on root: SCNNode) {
        if root.childNode(withName: "htCUMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPipeClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPipeClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUMBees(on root: SCNNode) {
        if root.childNode(withName: "htCUMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPipeClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUMDew(on root: SCNNode) {
        if root.childNode(withName: "htCUMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPipeClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPipeClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPipeClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUMStone(on root: SCNNode) {
        if root.childNode(withName: "htCUMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPipeClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPipeClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPipeClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUMBase(on root: SCNNode) {
        if root.childNode(withName: "htCUMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPipeClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPipeClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPipeClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
