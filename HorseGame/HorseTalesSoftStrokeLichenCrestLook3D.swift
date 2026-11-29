import SceneKit
import UIKit

/// Soft HT SoftStrokeLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrokeLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStsBlooms(on: root)
        addStsStems(on: root)
        addStsLeaves(on: root)
        addStsBees(on: root)
        addStsDew(on: root)
        addStsGrass(on: root)
        addStsButterfly(on: root)
        addStsStone(on: root)
        addStsSoil(on: root)
        addStsCloth(on: root)
        addStsBase(on: root)
        addStsShadow(on: root)
        polishSoftStrokeLichenCrestMaterials(on: root)
    }

    private static func addStsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrokeLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStsStems(on root: SCNNode) {
        if root.childNode(withName: "htStsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrokeLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrokeLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStsBees(on root: SCNNode) {
        if root.childNode(withName: "htStsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrokeLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStsDew(on root: SCNNode) {
        if root.childNode(withName: "htStsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrokeLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStsGrass(on root: SCNNode) {
        if root.childNode(withName: "htStsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrokeLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrokeLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStsStone(on root: SCNNode) {
        if root.childNode(withName: "htStsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrokeLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStsSoil(on root: SCNNode) {
        if root.childNode(withName: "htStsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrokeLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStsCloth(on root: SCNNode) {
        if root.childNode(withName: "htStsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrokeLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStsBase(on root: SCNNode) {
        if root.childNode(withName: "htStsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrokeLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStsShadow(on root: SCNNode) {
        if root.childNode(withName: "htStsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStsShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrokeLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrokeLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
