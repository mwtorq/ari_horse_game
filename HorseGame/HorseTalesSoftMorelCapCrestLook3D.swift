import SceneKit
import UIKit

/// Soft HT SoftMorelCapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMorelCapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMrcBlooms(on: root)
        addMrcStems(on: root)
        addMrcLeaves(on: root)
        addMrcBees(on: root)
        addMrcDew(on: root)
        addMrcGrass(on: root)
        addMrcButterfly(on: root)
        addMrcStone(on: root)
        addMrcSoil(on: root)
        addMrcCloth(on: root)
        addMrcBase(on: root)
        addMrcShadow(on: root)
        polishSoftMorelCapCrestMaterials(on: root)
    }

    private static func addMrcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMrcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMorelCapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrcStems(on root: SCNNode) {
        if root.childNode(withName: "htMrcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMorelCapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMrcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMrcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMorelCapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMrcBees(on root: SCNNode) {
        if root.childNode(withName: "htMrcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMorelCapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrcDew(on root: SCNNode) {
        if root.childNode(withName: "htMrcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMorelCapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMrcGrass(on root: SCNNode) {
        if root.childNode(withName: "htMrcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMorelCapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMrcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMrcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMorelCapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrcStone(on root: SCNNode) {
        if root.childNode(withName: "htMrcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMorelCapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMrcSoil(on root: SCNNode) {
        if root.childNode(withName: "htMrcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMorelCapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrcCloth(on root: SCNNode) {
        if root.childNode(withName: "htMrcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMorelCapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrcBase(on root: SCNNode) {
        if root.childNode(withName: "htMrcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMorelCapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrcShadow(on root: SCNNode) {
        if root.childNode(withName: "htMrcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrcShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMorelCapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMorelCapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
