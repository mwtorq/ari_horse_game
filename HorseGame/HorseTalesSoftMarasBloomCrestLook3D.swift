import SceneKit
import UIKit

/// Soft HT SoftMarasBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarasBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJyyBlooms(on: root)
        addJyyStems(on: root)
        addJyyLeaves(on: root)
        addJyyBees(on: root)
        addJyyDew(on: root)
        addJyyGrass(on: root)
        addJyyButterfly(on: root)
        addJyyStone(on: root)
        addJyySoil(on: root)
        addJyyCloth(on: root)
        addJyyBase(on: root)
        addJyyShadow(on: root)
        polishSoftMarasBloomCrestMaterials(on: root)
    }

    private static func addJyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarasBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJyyStems(on root: SCNNode) {
        if root.childNode(withName: "htJyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarasBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarasBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJyyBees(on root: SCNNode) {
        if root.childNode(withName: "htJyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarasBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJyyDew(on root: SCNNode) {
        if root.childNode(withName: "htJyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarasBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htJyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarasBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarasBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJyyStone(on root: SCNNode) {
        if root.childNode(withName: "htJyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarasBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJyySoil(on root: SCNNode) {
        if root.childNode(withName: "htJyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyySoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMarasBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htJyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMarasBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJyyBase(on root: SCNNode) {
        if root.childNode(withName: "htJyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMarasBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htJyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJyyShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMarasBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarasBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
