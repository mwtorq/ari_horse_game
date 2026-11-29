import SceneKit
import UIKit

/// Soft HT SoftWisteriaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWisteriaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXcqBlooms(on: root)
        addXcqStems(on: root)
        addXcqLeaves(on: root)
        addXcqBees(on: root)
        addXcqDew(on: root)
        addXcqGrass(on: root)
        addXcqButterfly(on: root)
        addXcqStone(on: root)
        addXcqSoil(on: root)
        addXcqCloth(on: root)
        addXcqBase(on: root)
        addXcqShadow(on: root)
        polishSoftWisteriaMossCrestMaterials(on: root)
    }

    private static func addXcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWisteriaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXcqStems(on root: SCNNode) {
        if root.childNode(withName: "htXcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWisteriaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWisteriaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXcqBees(on root: SCNNode) {
        if root.childNode(withName: "htXcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWisteriaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXcqDew(on root: SCNNode) {
        if root.childNode(withName: "htXcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWisteriaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htXcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWisteriaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWisteriaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXcqStone(on root: SCNNode) {
        if root.childNode(withName: "htXcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWisteriaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htXcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWisteriaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htXcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWisteriaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXcqBase(on root: SCNNode) {
        if root.childNode(withName: "htXcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWisteriaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htXcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXcqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWisteriaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWisteriaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
