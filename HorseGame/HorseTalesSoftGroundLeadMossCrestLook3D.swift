import SceneKit
import UIKit

/// Soft HT SoftGroundLeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundLeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIIBlooms(on: root)
        addEIIStems(on: root)
        addEIILeaves(on: root)
        addEIIBees(on: root)
        addEIIDew(on: root)
        addEIIGrass(on: root)
        addEIIButterfly(on: root)
        addEIIStone(on: root)
        addEIISoil(on: root)
        addEIICloth(on: root)
        addEIIBase(on: root)
        addEIIShadow(on: root)
        polishSoftGroundLeadMossCrestMaterials(on: root)
    }

    private static func addEIIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundLeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIIStems(on root: SCNNode) {
        if root.childNode(withName: "htEIIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundLeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundLeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIIBees(on root: SCNNode) {
        if root.childNode(withName: "htEIIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundLeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIIDew(on root: SCNNode) {
        if root.childNode(withName: "htEIIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundLeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundLeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundLeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIIStone(on root: SCNNode) {
        if root.childNode(withName: "htEIIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundLeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIISoil(on root: SCNNode) {
        if root.childNode(withName: "htEIISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundLeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIICloth(on root: SCNNode) {
        if root.childNode(withName: "htEIICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundLeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIIBase(on root: SCNNode) {
        if root.childNode(withName: "htEIIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundLeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundLeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundLeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
