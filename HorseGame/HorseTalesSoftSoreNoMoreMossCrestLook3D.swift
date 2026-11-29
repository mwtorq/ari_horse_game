import SceneKit
import UIKit

/// Soft HT SoftSoreNoMoreMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoreNoMoreMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDABlooms(on: root)
        addFDAStems(on: root)
        addFDALeaves(on: root)
        addFDABees(on: root)
        addFDADew(on: root)
        addFDAGrass(on: root)
        addFDAButterfly(on: root)
        addFDAStone(on: root)
        addFDASoil(on: root)
        addFDACloth(on: root)
        addFDABase(on: root)
        addFDAShadow(on: root)
        polishSoftSoreNoMoreMossCrestMaterials(on: root)
    }

    private static func addFDABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoreNoMoreMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDAStems(on root: SCNNode) {
        if root.childNode(withName: "htFDAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoreNoMoreMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoreNoMoreMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDABees(on root: SCNNode) {
        if root.childNode(withName: "htFDABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoreNoMoreMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDADew(on root: SCNNode) {
        if root.childNode(withName: "htFDADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoreNoMoreMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoreNoMoreMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoreNoMoreMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDAStone(on root: SCNNode) {
        if root.childNode(withName: "htFDAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoreNoMoreMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDASoil(on root: SCNNode) {
        if root.childNode(withName: "htFDASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoreNoMoreMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDACloth(on root: SCNNode) {
        if root.childNode(withName: "htFDACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoreNoMoreMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDABase(on root: SCNNode) {
        if root.childNode(withName: "htFDABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoreNoMoreMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoreNoMoreMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoreNoMoreMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
