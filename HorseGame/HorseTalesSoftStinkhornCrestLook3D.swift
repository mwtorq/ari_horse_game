import SceneKit
import UIKit

/// Soft HT SoftStinkhornCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStinkhornCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHccBlooms(on: root)
        addHccStems(on: root)
        addHccLeaves(on: root)
        addHccBees(on: root)
        addHccDew(on: root)
        addHccGrass(on: root)
        addHccButterfly(on: root)
        addHccStone(on: root)
        addHccSoil(on: root)
        addHccCloth(on: root)
        addHccBase(on: root)
        addHccShadow(on: root)
        polishSoftStinkhornCrestMaterials(on: root)
    }

    private static func addHccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStinkhornCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHccStems(on root: SCNNode) {
        if root.childNode(withName: "htHccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStinkhornCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStinkhornCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHccBees(on root: SCNNode) {
        if root.childNode(withName: "htHccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStinkhornCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHccDew(on root: SCNNode) {
        if root.childNode(withName: "htHccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStinkhornCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHccGrass(on root: SCNNode) {
        if root.childNode(withName: "htHccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStinkhornCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStinkhornCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHccStone(on root: SCNNode) {
        if root.childNode(withName: "htHccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStinkhornCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHccSoil(on root: SCNNode) {
        if root.childNode(withName: "htHccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStinkhornCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHccCloth(on root: SCNNode) {
        if root.childNode(withName: "htHccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStinkhornCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHccBase(on root: SCNNode) {
        if root.childNode(withName: "htHccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStinkhornCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHccShadow(on root: SCNNode) {
        if root.childNode(withName: "htHccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHccShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStinkhornCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStinkhornCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
