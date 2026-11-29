import SceneKit
import UIKit

/// Soft HT SoftHelmetBag2MossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetBag2MossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDIBlooms(on: root)
        addIDIStems(on: root)
        addIDILeaves(on: root)
        addIDIBees(on: root)
        addIDIDew(on: root)
        addIDIGrass(on: root)
        addIDIButterfly(on: root)
        addIDIStone(on: root)
        addIDISoil(on: root)
        addIDICloth(on: root)
        addIDIBase(on: root)
        addIDIShadow(on: root)
        polishSoftHelmetBag2MossCrestMaterials(on: root)
    }

    private static func addIDIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetBag2MossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDIStems(on root: SCNNode) {
        if root.childNode(withName: "htIDIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetBag2MossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetBag2MossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDIBees(on root: SCNNode) {
        if root.childNode(withName: "htIDIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetBag2MossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDIDew(on root: SCNNode) {
        if root.childNode(withName: "htIDIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetBag2MossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetBag2MossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetBag2MossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDIStone(on root: SCNNode) {
        if root.childNode(withName: "htIDIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetBag2MossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDISoil(on root: SCNNode) {
        if root.childNode(withName: "htIDISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetBag2MossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDICloth(on root: SCNNode) {
        if root.childNode(withName: "htIDICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetBag2MossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDIBase(on root: SCNNode) {
        if root.childNode(withName: "htIDIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetBag2MossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetBag2MossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetBag2MossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
