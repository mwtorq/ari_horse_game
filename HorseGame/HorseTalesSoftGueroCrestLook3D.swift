import SceneKit
import UIKit

/// Soft HT SoftGueroCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGueroCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGueBlooms(on: root)
        addGueStems(on: root)
        addGueLeaves(on: root)
        addGueBees(on: root)
        addGueDew(on: root)
        addGueGrass(on: root)
        addGueButterfly(on: root)
        addGueStone(on: root)
        addGueSoil(on: root)
        addGueCloth(on: root)
        addGueBase(on: root)
        addGueShadow(on: root)
        polishSoftGueroCrestMaterials(on: root)
    }

    private static func addGueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGueroCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGueStems(on root: SCNNode) {
        if root.childNode(withName: "htGueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGueroCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGueroCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGueBees(on root: SCNNode) {
        if root.childNode(withName: "htGueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGueroCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGueDew(on root: SCNNode) {
        if root.childNode(withName: "htGueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGueroCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGueGrass(on root: SCNNode) {
        if root.childNode(withName: "htGueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGueroCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGueroCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGueStone(on root: SCNNode) {
        if root.childNode(withName: "htGueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGueroCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGueSoil(on root: SCNNode) {
        if root.childNode(withName: "htGueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGueroCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGueCloth(on root: SCNNode) {
        if root.childNode(withName: "htGueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGueroCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGueBase(on root: SCNNode) {
        if root.childNode(withName: "htGueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGueroCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGueShadow(on root: SCNNode) {
        if root.childNode(withName: "htGueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGueShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGueroCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGueroCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
