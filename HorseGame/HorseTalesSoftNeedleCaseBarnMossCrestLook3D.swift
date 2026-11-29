import SceneKit
import UIKit

/// Soft HT SoftNeedleCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDABlooms(on: root)
        addKDAStems(on: root)
        addKDALeaves(on: root)
        addKDABees(on: root)
        addKDADew(on: root)
        addKDAGrass(on: root)
        addKDAButterfly(on: root)
        addKDAStone(on: root)
        addKDASoil(on: root)
        addKDACloth(on: root)
        addKDABase(on: root)
        addKDAShadow(on: root)
        polishSoftNeedleCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKDABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDAStems(on root: SCNNode) {
        if root.childNode(withName: "htKDAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDABees(on root: SCNNode) {
        if root.childNode(withName: "htKDABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDADew(on root: SCNNode) {
        if root.childNode(withName: "htKDADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDAStone(on root: SCNNode) {
        if root.childNode(withName: "htKDAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDASoil(on root: SCNNode) {
        if root.childNode(withName: "htKDASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDACloth(on root: SCNNode) {
        if root.childNode(withName: "htKDACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDABase(on root: SCNNode) {
        if root.childNode(withName: "htKDABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
