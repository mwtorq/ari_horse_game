import SceneKit
import UIKit

/// Soft HT SoftHelmetStrap2MossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetStrap2MossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDOBlooms(on: root)
        addIDOStems(on: root)
        addIDOLeaves(on: root)
        addIDOBees(on: root)
        addIDODew(on: root)
        addIDOGrass(on: root)
        addIDOButterfly(on: root)
        addIDOStone(on: root)
        addIDOSoil(on: root)
        addIDOCloth(on: root)
        addIDOBase(on: root)
        addIDOShadow(on: root)
        polishSoftHelmetStrap2MossCrestMaterials(on: root)
    }

    private static func addIDOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetStrap2MossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDOStems(on root: SCNNode) {
        if root.childNode(withName: "htIDOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetStrap2MossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetStrap2MossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDOBees(on root: SCNNode) {
        if root.childNode(withName: "htIDOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetStrap2MossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDODew(on root: SCNNode) {
        if root.childNode(withName: "htIDODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetStrap2MossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetStrap2MossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetStrap2MossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDOStone(on root: SCNNode) {
        if root.childNode(withName: "htIDOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetStrap2MossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetStrap2MossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetStrap2MossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDOBase(on root: SCNNode) {
        if root.childNode(withName: "htIDOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetStrap2MossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetStrap2MossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetStrap2MossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
