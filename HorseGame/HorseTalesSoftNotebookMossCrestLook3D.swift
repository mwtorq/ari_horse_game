import SceneKit
import UIKit

/// Soft HT SoftNotebookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNotebookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSkjBlooms(on: root)
        addSkjStems(on: root)
        addSkjLeaves(on: root)
        addSkjBees(on: root)
        addSkjDew(on: root)
        addSkjGrass(on: root)
        addSkjButterfly(on: root)
        addSkjStone(on: root)
        addSkjSoil(on: root)
        addSkjCloth(on: root)
        addSkjBase(on: root)
        addSkjShadow(on: root)
        polishSoftNotebookMossCrestMaterials(on: root)
    }

    private static func addSkjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSkjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNotebookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkjStems(on root: SCNNode) {
        if root.childNode(withName: "htSkjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNotebookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSkjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNotebookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSkjBees(on root: SCNNode) {
        if root.childNode(withName: "htSkjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNotebookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkjDew(on root: SCNNode) {
        if root.childNode(withName: "htSkjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNotebookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSkjGrass(on root: SCNNode) {
        if root.childNode(withName: "htSkjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNotebookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSkjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSkjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNotebookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkjStone(on root: SCNNode) {
        if root.childNode(withName: "htSkjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNotebookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkjSoil(on root: SCNNode) {
        if root.childNode(withName: "htSkjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNotebookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkjCloth(on root: SCNNode) {
        if root.childNode(withName: "htSkjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNotebookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkjBase(on root: SCNNode) {
        if root.childNode(withName: "htSkjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNotebookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkjShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNotebookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNotebookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
