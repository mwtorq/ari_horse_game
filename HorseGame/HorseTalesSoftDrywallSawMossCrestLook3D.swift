import SceneKit
import UIKit

/// Soft HT SoftDrywallSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrywallSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDABlooms(on: root)
        addDDAStems(on: root)
        addDDALeaves(on: root)
        addDDABees(on: root)
        addDDADew(on: root)
        addDDAGrass(on: root)
        addDDAButterfly(on: root)
        addDDAStone(on: root)
        addDDASoil(on: root)
        addDDACloth(on: root)
        addDDABase(on: root)
        addDDAShadow(on: root)
        polishSoftDrywallSawMossCrestMaterials(on: root)
    }

    private static func addDDABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrywallSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDAStems(on root: SCNNode) {
        if root.childNode(withName: "htDDAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrywallSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrywallSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDABees(on root: SCNNode) {
        if root.childNode(withName: "htDDABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrywallSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDADew(on root: SCNNode) {
        if root.childNode(withName: "htDDADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrywallSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrywallSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrywallSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDAStone(on root: SCNNode) {
        if root.childNode(withName: "htDDAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrywallSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDASoil(on root: SCNNode) {
        if root.childNode(withName: "htDDASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrywallSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDACloth(on root: SCNNode) {
        if root.childNode(withName: "htDDACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrywallSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDABase(on root: SCNNode) {
        if root.childNode(withName: "htDDABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrywallSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrywallSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrywallSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
