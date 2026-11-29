import SceneKit
import UIKit

/// Soft HT SoftXanthoriaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXanthoriaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXanBlooms(on: root)
        addXanStems(on: root)
        addXanLeaves(on: root)
        addXanBees(on: root)
        addXanDew(on: root)
        addXanGrass(on: root)
        addXanButterfly(on: root)
        addXanStone(on: root)
        addXanSoil(on: root)
        addXanCloth(on: root)
        addXanBase(on: root)
        addXanShadow(on: root)
        polishSoftXanthoriaCrestMaterials(on: root)
    }

    private static func addXanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softXanthoriaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXanStems(on root: SCNNode) {
        if root.childNode(withName: "htXanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softXanthoriaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softXanthoriaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXanBees(on root: SCNNode) {
        if root.childNode(withName: "htXanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softXanthoriaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXanDew(on root: SCNNode) {
        if root.childNode(withName: "htXanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softXanthoriaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXanGrass(on root: SCNNode) {
        if root.childNode(withName: "htXanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softXanthoriaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softXanthoriaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXanStone(on root: SCNNode) {
        if root.childNode(withName: "htXanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softXanthoriaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXanSoil(on root: SCNNode) {
        if root.childNode(withName: "htXanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXanthoriaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXanCloth(on root: SCNNode) {
        if root.childNode(withName: "htXanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXanthoriaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXanBase(on root: SCNNode) {
        if root.childNode(withName: "htXanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXanthoriaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXanShadow(on root: SCNNode) {
        if root.childNode(withName: "htXanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXanShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXanthoriaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXanthoriaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
