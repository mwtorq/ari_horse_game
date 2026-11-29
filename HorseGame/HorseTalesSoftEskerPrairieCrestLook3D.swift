import SceneKit
import UIKit

/// Soft HT SoftEskerPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEskerPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEskBlooms(on: root)
        addEskStems(on: root)
        addEskLeaves(on: root)
        addEskBees(on: root)
        addEskDew(on: root)
        addEskGrass(on: root)
        addEskButterfly(on: root)
        addEskStone(on: root)
        addEskSoil(on: root)
        addEskCloth(on: root)
        addEskBase(on: root)
        addEskShadow(on: root)
        polishSoftEskerPrairieCrestMaterials(on: root)
    }

    private static func addEskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEskerPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEskStems(on root: SCNNode) {
        if root.childNode(withName: "htEskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEskerPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEskerPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEskBees(on root: SCNNode) {
        if root.childNode(withName: "htEskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEskerPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEskDew(on root: SCNNode) {
        if root.childNode(withName: "htEskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEskerPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEskGrass(on root: SCNNode) {
        if root.childNode(withName: "htEskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEskerPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEskerPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEskStone(on root: SCNNode) {
        if root.childNode(withName: "htEskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEskerPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEskSoil(on root: SCNNode) {
        if root.childNode(withName: "htEskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEskerPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEskCloth(on root: SCNNode) {
        if root.childNode(withName: "htEskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEskerPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEskBase(on root: SCNNode) {
        if root.childNode(withName: "htEskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEskerPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEskShadow(on root: SCNNode) {
        if root.childNode(withName: "htEskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEskShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEskerPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEskerPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
