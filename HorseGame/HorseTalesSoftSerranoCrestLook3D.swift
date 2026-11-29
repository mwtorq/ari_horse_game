import SceneKit
import UIKit

/// Soft HT SoftSerranoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSerranoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSesBlooms(on: root)
        addSesStems(on: root)
        addSesLeaves(on: root)
        addSesBees(on: root)
        addSesDew(on: root)
        addSesGrass(on: root)
        addSesButterfly(on: root)
        addSesStone(on: root)
        addSesSoil(on: root)
        addSesCloth(on: root)
        addSesBase(on: root)
        addSesShadow(on: root)
        polishSoftSerranoCrestMaterials(on: root)
    }

    private static func addSesBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSesBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSerranoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSesStems(on root: SCNNode) {
        if root.childNode(withName: "htSesStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSerranoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSesLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSesLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSerranoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSesBees(on root: SCNNode) {
        if root.childNode(withName: "htSesBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSerranoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSesDew(on root: SCNNode) {
        if root.childNode(withName: "htSesDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSerranoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSesGrass(on root: SCNNode) {
        if root.childNode(withName: "htSesGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSerranoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSesButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSesButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSerranoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSesStone(on root: SCNNode) {
        if root.childNode(withName: "htSesStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSerranoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSesSoil(on root: SCNNode) {
        if root.childNode(withName: "htSesSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSerranoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSesCloth(on root: SCNNode) {
        if root.childNode(withName: "htSesCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSerranoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSesBase(on root: SCNNode) {
        if root.childNode(withName: "htSesBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSerranoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSesShadow(on root: SCNNode) {
        if root.childNode(withName: "htSesShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSesShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSerranoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSerranoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
