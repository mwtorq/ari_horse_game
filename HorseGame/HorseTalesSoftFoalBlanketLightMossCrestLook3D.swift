import SceneKit
import UIKit

/// Soft HT SoftFoalBlanketLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalBlanketLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDABlooms(on: root)
        addGDAStems(on: root)
        addGDALeaves(on: root)
        addGDABees(on: root)
        addGDADew(on: root)
        addGDAGrass(on: root)
        addGDAButterfly(on: root)
        addGDAStone(on: root)
        addGDASoil(on: root)
        addGDACloth(on: root)
        addGDABase(on: root)
        addGDAShadow(on: root)
        polishSoftFoalBlanketLightMossCrestMaterials(on: root)
    }

    private static func addGDABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalBlanketLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDAStems(on root: SCNNode) {
        if root.childNode(withName: "htGDAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalBlanketLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalBlanketLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDABees(on root: SCNNode) {
        if root.childNode(withName: "htGDABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalBlanketLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDADew(on root: SCNNode) {
        if root.childNode(withName: "htGDADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalBlanketLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalBlanketLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalBlanketLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDAStone(on root: SCNNode) {
        if root.childNode(withName: "htGDAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalBlanketLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDASoil(on root: SCNNode) {
        if root.childNode(withName: "htGDASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFoalBlanketLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDACloth(on root: SCNNode) {
        if root.childNode(withName: "htGDACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFoalBlanketLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDABase(on root: SCNNode) {
        if root.childNode(withName: "htGDABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFoalBlanketLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFoalBlanketLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalBlanketLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
